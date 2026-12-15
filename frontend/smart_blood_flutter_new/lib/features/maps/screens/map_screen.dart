import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/donor_location_model.dart';
import '../services/map_api_service.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {

  //==================================================
  // Current User Location
  //==================================================

  LatLng currentLocation = const LatLng(
    9.9252,
    78.1198,
  );

  final MapController mapController = MapController();

  final MapApiService mapApiService = MapApiService();

  List<DonorLocationModel> donors = [];

  bool isLoading = true;

  //==================================================
  // Blood Group Filter
  //==================================================

  String selectedBloodGroup = "All";
  String selectedDistance = "All";

  final List<String> distanceOptions = [

    "All",

    "5 km",

    "10 km",

    "20 km",

    "50 km",

  ];
  final List<String> bloodGroups = [

    "All",

    "A+",
    "A-",

    "B+",
    "B-",

    "AB+",
    "AB-",

    "O+",
    "O-",

  ];

  @override
  void initState() {

    super.initState();

    _getCurrentLocation();

    _loadDonors();
  }

  //==================================================
  // Get Current GPS Location
  //==================================================

  Future<void> _getCurrentLocation() async {

    bool serviceEnabled;

    LocationPermission permission;

    serviceEnabled =
    await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {

      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(

          content: Text(
            "Please Enable Location",
          ),

        ),

      );

      return;

    }

    permission =
    await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {

      permission =
      await Geolocator.requestPermission();

    }

    if (permission == LocationPermission.denied ||
        permission ==
            LocationPermission.deniedForever) {

      return;

    }

    Position position =
    await Geolocator.getCurrentPosition();

    setState(() {

      currentLocation = LatLng(

        position.latitude,

        position.longitude,

      );

      isLoading = false;

    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      mapController.move(
        currentLocation,
        15,
      );
    });
  }

  //==================================================
  // Load Donors
  //==================================================

  Future<void> _loadDonors() async {

    try {

      donors =
      await mapApiService.getAllDonors();

      setState(() {});

    } catch (e) {

      debugPrint(e.toString());

    }

  }

  //==================================================
  // Blood Group Marker Color
  //==================================================

  Color getMarkerColor(String bloodGroup) {

    switch (bloodGroup.toUpperCase()) {

      case "O+":
      case "O-":
        return Colors.red;

      case "A+":
      case "A-":
        return Colors.green;

      case "B+":
      case "B-":
        return Colors.purple;

      case "AB+":
      case "AB-":
        return Colors.orange;

      default:
        return Colors.grey;

    }

  }

  //==================================================
  // Distance
  //==================================================

  double calculateDistance(
      DonorLocationModel donor) {

    if (donor.latitude == null ||
        donor.longitude == null) {

      return 0;

    }

    double meters =
    Geolocator.distanceBetween(

      currentLocation.latitude,

      currentLocation.longitude,

      donor.latitude!,

      donor.longitude!,

    );

    return meters / 1000;

  }
//=========================================
// Radius Filter
//=========================================

  bool isWithinRadius(DonorLocationModel donor) {

    if (selectedDistance == "All") {
      return true;
    }

    double distance = calculateDistance(donor);

    switch (selectedDistance) {

      case "5 km":
        return distance <= 5;

      case "10 km":
        return distance <= 10;

      case "20 km":
        return distance <= 20;

      case "50 km":
        return distance <= 50;

      default:
        return true;

    }
  }
  //==================================================
  // Call Donor
  //==================================================

  Future<void> callDonor(
      String phoneNumber) async {

    final Uri uri = Uri(

      scheme: "tel",

      path: phoneNumber,

    );

    await launchUrl(uri);

  }

  //==================================================
  // Navigate
  //==================================================

  Future<void> navigateToDonor(
      DonorLocationModel donor) async {

    final Uri googleMap = Uri.parse(

      "https://www.google.com/maps/search/?api=1&query=${donor.latitude},${donor.longitude}",

    );

    await launchUrl(

      googleMap,

      mode: LaunchMode.externalApplication,

    );

  }
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Nearby Blood Donors",
        ),

        centerTitle: true,

      ),

      body: isLoading

          ? const Center(
        child: CircularProgressIndicator(),
      )

          : Column(

        children: [

          //==================================
          // Blood Group Dropdown
          //==================================

          Padding(

            padding: const EdgeInsets.all(12),

            child: Column(

              children: [

                //--------------------------------
                // Blood Group Dropdown
                //--------------------------------

                DropdownButtonFormField<String>(

                  value: selectedBloodGroup,

                  decoration: InputDecoration(

                    labelText: "Blood Group",

                    border: OutlineInputBorder(

                      borderRadius:
                      BorderRadius.circular(12),

                    ),

                  ),

                  items: bloodGroups.map(

                        (group) {

                      return DropdownMenuItem(

                        value: group,

                        child: Text(group),

                      );

                    },

                  ).toList(),

                  onChanged: (value) {

                    setState(() {

                      selectedBloodGroup = value!;

                    });

                  },

                ),

                const SizedBox(height: 12),

                //--------------------------------
                // Distance Dropdown
                //--------------------------------

                DropdownButtonFormField<String>(

                  value: selectedDistance,

                  decoration: InputDecoration(

                    labelText: "Distance",

                    border: OutlineInputBorder(

                      borderRadius:
                      BorderRadius.circular(12),

                    ),

                  ),

                  items: distanceOptions.map(

                        (distance) {

                      return DropdownMenuItem(

                        value: distance,

                        child: Text(distance),

                      );

                    },

                  ).toList(),

                  onChanged: (value) {

                    setState(() {

                      selectedDistance = value!;

                    });

                  },

                ),

              ],

            ),

          ),
          //==================================
          // Map
          //==================================

          Expanded(

            child: FlutterMap(

              mapController: mapController,

              options: MapOptions(

                initialCenter: currentLocation,

                initialZoom: 15,

              ),

              children: [

                TileLayer(

                  urlTemplate:
                  "https://tile.openstreetmap.org/{z}/{x}/{y}.png",

                  userAgentPackageName:
                  "com.example.smart_blood_flutter_new",

                ),

                MarkerLayer(

                  markers: [

                    //==========================
                    // Current User Marker
                    //==========================

                    Marker(

                      point: currentLocation,

                      width: 80,

                      height: 80,

                      child: const Icon(

                        Icons.my_location,

                        color: Colors.blue,

                        size: 45,

                      ),

                    ),

                    //==========================
                    // Donor Markers
                    //==========================

                    ...donors

                        .where(

                            (donor) =>

                        donor.latitude != null &&

                            donor.longitude != null &&

                            donor.eligible &&

                            (

                                selectedBloodGroup == "All"

                                    ||

                                    donor.bloodGroup == selectedBloodGroup

                            )

                            &&

                            isWithinRadius(donor)

                    )

                        .map(

                          (donor) => Marker(

                        point: LatLng(

                          donor.latitude!,

                          donor.longitude!,

                        ),

                        width: 60,

                        height: 60,

                        child: GestureDetector(

                          onTap: () {

                            showDialog(

                              context: context,

                              builder: (_) => AlertDialog(

                                shape:
                                RoundedRectangleBorder(

                                  borderRadius:
                                  BorderRadius.circular(
                                    18,
                                  ),

                                ),

                                title: Row(

                                  children: [

                                    const CircleAvatar(

                                      backgroundColor:
                                      Colors.red,

                                      child: Icon(

                                        Icons.favorite,

                                        color: Colors.white,

                                      ),

                                    ),

                                    const SizedBox(
                                      width: 12,
                                    ),

                                    Expanded(

                                      child: Text(

                                        donor.fullName,

                                        style:
                                        const TextStyle(

                                          fontWeight:
                                          FontWeight.bold,

                                          fontSize: 24,

                                        ),

                                      ),

                                    ),

                                  ],

                                ),

                                content: Column(

                                  mainAxisSize:
                                  MainAxisSize.min,

                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,

                                  children: [

                                    Row(

                                      children: [

                                        const Icon(
                                          Icons.bloodtype,
                                          color: Colors.red,
                                        ),

                                        const SizedBox(
                                          width: 12,
                                        ),

                                        Text(
                                          donor.bloodGroup,
                                        ),

                                      ],

                                    ),

                                    const SizedBox(
                                      height: 12,
                                    ),

                                    Row(

                                      children: [

                                        const Icon(
                                          Icons.location_city,
                                          color: Colors.blue,
                                        ),

                                        const SizedBox(
                                          width: 12,
                                        ),

                                        Expanded(

                                          child: Text(
                                            donor.city,
                                          ),

                                        ),

                                      ],

                                    ),

                                    const SizedBox(
                                      height: 12,
                                    ),

                                    Row(

                                      children: [

                                        const Icon(
                                          Icons.social_distance,
                                          color: Colors.green,
                                        ),

                                        const SizedBox(
                                          width: 12,
                                        ),

                                        Text(

                                          "${calculateDistance(donor).toStringAsFixed(2)} km",

                                        ),

                                      ],

                                    ),

                                    const SizedBox(
                                      height: 12,
                                    ),

                                    Row(

                                      children: [

                                        const Icon(
                                          Icons.phone,
                                          color: Colors.orange,
                                        ),

                                        const SizedBox(
                                          width: 12,
                                        ),

                                        Expanded(

                                          child: Text(

                                            donor.phoneNumber,

                                          ),

                                        ),

                                      ],

                                    ),

                                  ],

                                ),

                                actions: [

                                  SizedBox(

                                    width: double.infinity,

                                    child:
                                    ElevatedButton.icon(

                                      onPressed: () {

                                        callDonor(

                                          donor.phoneNumber,

                                        );

                                      },

                                      icon: const Icon(
                                        Icons.call,
                                      ),

                                      label: const Text(
                                        "Call",
                                      ),

                                    ),

                                  ),

                                  const SizedBox(
                                    height: 8,
                                  ),

                                  SizedBox(

                                    width: double.infinity,

                                    child:
                                    ElevatedButton.icon(

                                      onPressed: () {

                                        navigateToDonor(
                                          donor,
                                        );

                                      },

                                      icon: const Icon(
                                        Icons.navigation,
                                      ),

                                      label: const Text(
                                        "Navigate",
                                      ),

                                    ),

                                  ),

                                  TextButton(

                                    onPressed: () {

                                      Navigator.pop(
                                        context,
                                      );

                                    },

                                    child: const Text(
                                      "Close",
                                    ),

                                  ),

                                ],

                              ),

                            );

                          },

                          child: Icon(

                            Icons.favorite,

                            color: getMarkerColor(

                              donor.bloodGroup,

                            ),

                            size: 38,

                          ),

                        ),

                      ),

                    )

                        .toList(),

                  ],

                ),

              ],

            ),

          ),

        ],

      ),

    );

  }

}