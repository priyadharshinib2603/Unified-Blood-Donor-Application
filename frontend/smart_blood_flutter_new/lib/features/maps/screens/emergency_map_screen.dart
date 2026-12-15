import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:smart_blood_flutter_new/features/donors/widgets/donor_bottom_navigation.dart';

import '../models/hospital_location_model.dart';
import '../services/map_api_service.dart';


class EmergencyMapScreen extends StatefulWidget {

  const EmergencyMapScreen({
    super.key,
  });

  @override
  State<EmergencyMapScreen> createState() =>
      _EmergencyMapScreenState();
}


class _EmergencyMapScreenState
    extends State<EmergencyMapScreen> {

  // ==========================================
  // MAP CONTROLLER
  // ==========================================

  final MapController mapController =
  MapController();


  // ==========================================
  // API SERVICE
  // ==========================================

  final MapApiService _mapApiService =
  MapApiService();


  // ==========================================
  // DEFAULT LOCATION
  // ==========================================

  final LatLng initialLocation =
  const LatLng(
    9.9252,
    78.1198,
  );


  // ==========================================
  // HOSPITAL STATE
  // ==========================================

  List<HospitalLocationModel> hospitals =
  [];

  bool isLoading = true;

  String? errorMessage;


  // ==========================================
  // INIT
  // ==========================================

  @override
  void initState() {

    super.initState();

    _loadHospitals();
  }


  // ==========================================
  // LOAD HOSPITALS
  // ==========================================

  Future<void> _loadHospitals() async {

    setState(() {

      isLoading = true;

      errorMessage = null;
    });


    try {

      final List<HospitalLocationModel>
      loadedHospitals =
      await _mapApiService
          .getAllHospitals();


      if (!mounted) {
        return;
      }


      setState(() {

        hospitals =
            loadedHospitals
                .where(
                  (hospital) =>
              hospital.latitude != null &&
                  hospital.longitude != null,
            )
                .toList();

        isLoading = false;
      });


      debugPrint(
        "==========================================",
      );

      debugPrint(
        "MAP HOSPITALS LOADED",
      );

      debugPrint(
        "Total hospitals: "
            "${loadedHospitals.length}",
      );

      debugPrint(
        "Hospitals with coordinates: "
            "${hospitals.length}",
      );


      for (final hospital in hospitals) {

        debugPrint(
          "Hospital: "
              "${hospital.hospitalName}",
        );

        debugPrint(
          "ID: ${hospital.id}",
        );

        debugPrint(
          "Latitude: ${hospital.latitude}",
        );

        debugPrint(
          "Longitude: ${hospital.longitude}",
        );
      }


      debugPrint(
        "==========================================",
      );

    } catch (e) {

      debugPrint(
        "Hospital Map Error: $e",
      );


      if (!mounted) {
        return;
      }


      setState(() {

        isLoading = false;

        errorMessage = e.toString();
      });
    }
  }


  // ==========================================
  // CALL HOSPITAL
  // ==========================================

  Future<void> callHospital(
      String phoneNumber) async {

    final Uri phoneUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );


    if (await canLaunchUrl(phoneUri)) {

      await launchUrl(phoneUri);

    } else {

      if (mounted) {

        ScaffoldMessenger.of(context)
            .showSnackBar(
          const SnackBar(
            content:
            Text("Unable to make phone call"),
          ),
        );
      }
    }
  }


  // ==========================================
  // NAVIGATE TO HOSPITAL
  // ==========================================

  Future<void> navigateToHospital(
      HospitalLocationModel hospital) async {

    if (hospital.latitude == null ||
        hospital.longitude == null) {

      if (mounted) {

        ScaffoldMessenger.of(context)
            .showSnackBar(
          const SnackBar(
            content:
            Text(
              "Hospital location is unavailable.",
            ),
          ),
        );
      }

      return;
    }


    final Uri googleMapsUrl =
    Uri.parse(
      "https://www.google.com/maps/dir/"
          "?api=1"
          "&destination="
          "${hospital.latitude},"
          "${hospital.longitude}",
    );


    debugPrint(
      "Navigation URL:",
    );

    debugPrint(
      googleMapsUrl.toString(),
    );


    try {

      final bool launched =
      await launchUrl(
        googleMapsUrl,
        mode:
        LaunchMode.externalApplication,
      );


      debugPrint(
        "Launch Result: $launched",
      );


      if (!launched && mounted) {

        ScaffoldMessenger.of(context)
            .showSnackBar(
          const SnackBar(
            content:
            Text(
              "Could not open Google Maps",
            ),
          ),
        );
      }

    } catch (e) {

      debugPrint(
        "Navigation Error: $e",
      );


      if (mounted) {

        ScaffoldMessenger.of(context)
            .showSnackBar(
          SnackBar(
            content:
            Text("Error: $e"),
          ),
        );
      }
    }
  }


  // ==========================================
  // BUILD
  // ==========================================

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title:
        const Text(
          "Emergency Map",
        ),

        centerTitle: true,

        actions: [

          IconButton(
            onPressed: _loadHospitals,
            icon:
            const Icon(
              Icons.refresh,
            ),
          ),
        ],
      ),


      body: _buildBody(),


      bottomNavigationBar:
      const DonorBottomNavigation(
        currentIndex: 2,
      ),
    );
  }


  // ==========================================
  // BODY
  // ==========================================

  Widget _buildBody() {

    // ========================================
    // LOADING
    // ========================================

    if (isLoading) {

      return const Center(
        child:
        CircularProgressIndicator(),
      );
    }


    // ========================================
    // ERROR
    // ========================================

    if (errorMessage != null) {

      return Center(

        child: Padding(

          padding:
          const EdgeInsets.all(24),

          child: Column(

            mainAxisSize:
            MainAxisSize.min,

            children: [

              const Icon(
                Icons.error_outline,
                color: Colors.red,
                size: 50,
              ),

              const SizedBox(
                height: 16,
              ),

              const Text(
                "Unable to load hospitals",
                style:
                TextStyle(
                  fontSize: 20,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 10,
              ),

              Text(
                errorMessage!,
                textAlign:
                TextAlign.center,
              ),

              const SizedBox(
                height: 20,
              ),

              ElevatedButton.icon(

                onPressed:
                _loadHospitals,

                icon:
                const Icon(
                  Icons.refresh,
                ),

                label:
                const Text(
                  "Try Again",
                ),
              ),
            ],
          ),
        ),
      );
    }


    // ========================================
    // NO HOSPITALS
    // ========================================

    if (hospitals.isEmpty) {

      return const Center(

        child: Column(

          mainAxisSize:
          MainAxisSize.min,

          children: [

            Icon(
              Icons.local_hospital_outlined,
              size: 60,
              color: Colors.grey,
            ),

            SizedBox(
              height: 16,
            ),

            Text(
              "No hospitals available",
              style:
              TextStyle(
                fontSize: 18,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            SizedBox(
              height: 8,
            ),

            Text(
              "No active hospitals with "
                  "location data were found.",
              textAlign:
              TextAlign.center,
            ),
          ],
        ),
      );
    }


    // ========================================
    // MAP
    // ========================================

    return FlutterMap(

      mapController:
      mapController,

      options:
      MapOptions(

        initialCenter:
        initialLocation,

        initialZoom:
        14,
      ),


      children: [

        // ====================================
        // OPEN STREET MAP
        // ====================================

        TileLayer(

          urlTemplate:
          "https://tile.openstreetmap.org/"
              "{z}/{x}/{y}.png",

          userAgentPackageName:
          "com.example.smart_blood_flutter_new",
        ),


        // ====================================
        // MARKERS
        // ====================================

        MarkerLayer(

          markers: [

            // ================================
            // CURRENT LOCATION
            // ================================

            Marker(

              point:
              initialLocation,

              width: 80,

              height: 80,

              child:
              const Icon(
                Icons.my_location,
                color: Colors.blue,
                size: 40,
              ),
            ),


            // ================================
            // DATABASE HOSPITALS
            // ================================

            ...hospitals.map(
                  (hospital) {

                return Marker(

                  point:
                  LatLng(
                    hospital.latitude!,
                    hospital.longitude!,
                  ),

                  width: 60,

                  height: 60,

                  child:
                  GestureDetector(

                    onTap: () {

                      _showHospitalDetails(
                        hospital,
                      );
                    },

                    child:
                    const Icon(
                      Icons.local_hospital,
                      color: Colors.red,
                      size: 40,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
  }


  // ==========================================
  // HOSPITAL DETAILS
  // ==========================================

  void _showHospitalDetails(
      HospitalLocationModel hospital) {

    showDialog(

      context: context,

      builder: (context) {

        return AlertDialog(

          shape:
          RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(18),
          ),


          title:
          Row(

            children: [

              const CircleAvatar(

                backgroundColor:
                Colors.red,

                child:
                Icon(
                  Icons.local_hospital,
                  color:
                  Colors.white,
                ),
              ),


              const SizedBox(
                width: 12,
              ),


              Expanded(

                child: Text(

                  hospital.hospitalName,

                  style:
                  const TextStyle(
                    fontWeight:
                    FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
            ],
          ),


          content:
          Column(

            mainAxisSize:
            MainAxisSize.min,

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              // ============================
              // ADDRESS
              // ============================

              Row(

                children: [

                  const Icon(
                    Icons.location_on,
                    color: Colors.red,
                  ),

                  const SizedBox(
                    width: 10,
                  ),

                  Expanded(
                    child:
                    Text(
                      hospital.address,
                    ),
                  ),
                ],
              ),


              const SizedBox(
                height: 12,
              ),


              // ============================
              // PHONE
              // ============================

              Row(

                children: [

                  const Icon(
                    Icons.phone,
                    color: Colors.green,
                  ),

                  const SizedBox(
                    width: 10,
                  ),

                  Expanded(
                    child:
                    Text(
                      hospital.phoneNumber,
                    ),
                  ),
                ],
              ),


              const SizedBox(
                height: 12,
              ),


              // ============================
              // TYPE
              // ============================

              Row(

                children: [

                  const Icon(
                    Icons.local_hospital,
                    color: Colors.blue,
                  ),

                  const SizedBox(
                    width: 10,
                  ),

                  Expanded(
                    child:
                    Text(
                      hospital.hospitalType,
                    ),
                  ),
                ],
              ),


              // ============================
              // CITY
              // ============================

              if (hospital.city != null) ...[

                const SizedBox(
                  height: 12,
                ),

                Row(

                  children: [

                    const Icon(
                      Icons.location_city,
                      color: Colors.orange,
                    ),

                    const SizedBox(
                      width: 10,
                    ),

                    Expanded(
                      child:
                      Text(
                        hospital.city!,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),


          actions: [

            // ============================
            // CALL
            // ============================

            ElevatedButton.icon(

              onPressed: () {

                if (hospital.phoneNumber
                    .trim()
                    .isNotEmpty) {

                  callHospital(
                    hospital.phoneNumber,
                  );
                }
              },

              icon:
              const Icon(
                Icons.call,
              ),

              label:
              const Text(
                "Call",
              ),
            ),


            // ============================
            // NAVIGATE
            // ============================

            ElevatedButton.icon(

              onPressed: () {

                navigateToHospital(
                  hospital,
                );
              },

              icon:
              const Icon(
                Icons.navigation,
              ),

              label:
              const Text(
                "Navigate",
              ),
            ),


            // ============================
            // CLOSE
            // ============================

            TextButton(

              onPressed: () {

                Navigator.pop(
                  context,
                );
              },

              child:
              const Text(
                "Close",
              ),
            ),
          ],
        );
      },
    );
  }
}