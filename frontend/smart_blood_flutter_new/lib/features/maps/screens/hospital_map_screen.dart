import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../models/donor_location_model.dart';
import '../services/map_api_service.dart';
import '../services/location_service.dart';

class HospitalMapScreen extends StatefulWidget {
  const HospitalMapScreen({
    super.key,
  });

  @override
  State<HospitalMapScreen> createState() =>
      _HospitalMapScreenState();
}

class _HospitalMapScreenState
    extends State<HospitalMapScreen> {

  // ==========================================
  // SERVICES
  // ==========================================

  final MapApiService _mapApiService =
  MapApiService();

  final LocationService _locationService =
  LocationService();

  final MapController _mapController =
  MapController();

  // ==========================================
  // DATA
  // ==========================================

  List<DonorLocationModel> _allDonors = [];

  List<DonorLocationModel> _filteredDonors = [];

  // ==========================================
  // LOCATION
  // ==========================================

  LatLng? _hospitalLocation;

  // ==========================================
  // FILTERS
  // ==========================================

  String _selectedBloodGroup = "ALL";

  double _selectedRadius = 25;

  // ==========================================
  // UI STATE
  // ==========================================

  bool _isLoading = true;

  bool _isRefreshing = false;

  String? _errorMessage;

  // ==========================================
  // COLORS
  // ==========================================

  static const Color primaryRed =
  Color(0xFFC62828);

  static const Color darkRed =
  Color(0xFFB71C1C);

  static const Color softRed =
  Color(0xFFFDECEA);

  static const Color backgroundColor =
  Color(0xFFF7F7F7);

  // ==========================================
  // BLOOD GROUPS
  // ==========================================

  final List<String> _bloodGroups = [
    "ALL",
    "A_POSITIVE",
    "A_NEGATIVE",
    "B_POSITIVE",
    "B_NEGATIVE",
    "AB_POSITIVE",
    "AB_NEGATIVE",
    "O_POSITIVE",
    "O_NEGATIVE",
  ];

  // ==========================================
  // INIT
  // ==========================================

  @override
  void initState() {
    super.initState();

    _initializeMap();
  }

  // ==========================================
  // INITIALIZE MAP
  // ==========================================

  Future<void> _initializeMap() async {

    try {

      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });

      // ----------------------------------------
      // GET CURRENT LOCATION
      // ----------------------------------------

      final position =
      await _locationService
          .getCurrentLocation();

      if (position == null) {

        throw Exception(
          "Unable to get your current location. "
              "Please enable GPS permission.",
        );
      }

      final location = LatLng(
        position.latitude,
        position.longitude,
      );

      // ----------------------------------------
      // SAVE LOCATION
      // ----------------------------------------

      _hospitalLocation = location;

      // ----------------------------------------
      // LOAD DONORS
      // ----------------------------------------

      final donors =
      await _mapApiService.getAllDonors();

      // ----------------------------------------
      // SAVE DONORS
      // ----------------------------------------

      _allDonors = donors;

      // ----------------------------------------
      // APPLY FILTER
      // ----------------------------------------

      _applyFilters();

      if (mounted) {

        setState(() {
          _isLoading = false;
        });
      }

    } catch (e) {

      if (mounted) {

        setState(() {

          _isLoading = false;

          _errorMessage =
              e.toString()
                  .replaceFirst(
                "Exception: ",
                "",
              );
        });
      }
    }
  }

  // ==========================================
  // APPLY FILTERS
  // ==========================================

  void _applyFilters() {

    if (_hospitalLocation == null) {
      return;
    }

    final Distance distanceCalculator =
    const Distance();

    final List<DonorLocationModel> results = [];

    for (final donor in _allDonors) {

      // ----------------------------------------
      // ONLY ELIGIBLE DONORS
      // ----------------------------------------

      if (!donor.eligible) {
        continue;
      }

      // ----------------------------------------
      // VALID LOCATION REQUIRED
      // ----------------------------------------

      if (donor.latitude == null ||
          donor.longitude == null) {
        continue;
      }

      // ----------------------------------------
      // BLOOD GROUP FILTER
      // ----------------------------------------

      if (_selectedBloodGroup != "ALL") {

        if (donor.bloodGroup !=
            _selectedBloodGroup) {
          continue;
        }
      }

      // ----------------------------------------
      // DISTANCE CALCULATION
      // ----------------------------------------

      final double distanceInMeters =
      distanceCalculator.as(
        LengthUnit.Meter,
        _hospitalLocation!,
        LatLng(
          donor.latitude!,
          donor.longitude!,
        ),
      );

      final double distanceInKm =
          distanceInMeters / 1000;

      // ----------------------------------------
      // RADIUS FILTER
      // ----------------------------------------

      if (distanceInKm <= _selectedRadius) {

        results.add(donor);
      }
    }

    // ----------------------------------------
    // SORT BY DISTANCE
    // ----------------------------------------

    results.sort((a, b) {

      final distanceA =
      distanceCalculator.as(
        LengthUnit.Meter,
        _hospitalLocation!,
        LatLng(
          a.latitude!,
          a.longitude!,
        ),
      );

      final distanceB =
      distanceCalculator.as(
        LengthUnit.Meter,
        _hospitalLocation!,
        LatLng(
          b.latitude!,
          b.longitude!,
        ),
      );

      return distanceA.compareTo(distanceB);
    });

    setState(() {

      _filteredDonors = results;
    });
  }

  // ==========================================
  // REFRESH MAP
  // ==========================================

  Future<void> _refreshMap() async {

    if (_isRefreshing) {
      return;
    }

    setState(() {
      _isRefreshing = true;
    });

    try {

      final position =
      await _locationService
          .getCurrentLocation();

      if (position != null) {

        _hospitalLocation = LatLng(
          position.latitude,
          position.longitude,
        );
      }

      final donors =
      await _mapApiService.getAllDonors();

      _allDonors = donors;

      _applyFilters();

    } catch (e) {

      if (mounted) {

        ScaffoldMessenger.of(context)
            .showSnackBar(
          SnackBar(
            content: Text(
              e.toString()
                  .replaceFirst(
                "Exception: ",
                "",
              ),
            ),
          ),
        );
      }

    } finally {

      if (mounted) {

        setState(() {
          _isRefreshing = false;
        });
      }
    }
  }

  // ==========================================
  // MOVE TO HOSPITAL LOCATION
  // ==========================================

  void _moveToHospital() {

    if (_hospitalLocation == null) {
      return;
    }

    _mapController.move(
      _hospitalLocation!,
      13,
    );
  }

  // ==========================================
  // BLOOD GROUP DISPLAY
  // ==========================================

  String _formatBloodGroup(
      String bloodGroup) {

    switch (bloodGroup) {

      case "A_POSITIVE":
        return "A+";

      case "A_NEGATIVE":
        return "A-";

      case "B_POSITIVE":
        return "B+";

      case "B_NEGATIVE":
        return "B-";

      case "AB_POSITIVE":
        return "AB+";

      case "AB_NEGATIVE":
        return "AB-";

      case "O_POSITIVE":
        return "O+";

      case "O_NEGATIVE":
        return "O-";

      default:
        return bloodGroup;
    }
  }

  // ==========================================
  // DONOR DISTANCE
  // ==========================================

  double _getDonorDistance(
      DonorLocationModel donor) {

    if (_hospitalLocation == null ||
        donor.latitude == null ||
        donor.longitude == null) {
      return 0;
    }

    const Distance distance =
    Distance();

    final meters =
    distance.as(
      LengthUnit.Meter,
      _hospitalLocation!,
      LatLng(
        donor.latitude!,
        donor.longitude!,
      ),
    );

    return meters / 1000;
  }

  // ==========================================
  // DONOR MARKERS
  // ==========================================

  List<Marker> _buildDonorMarkers() {

    return _filteredDonors
        .where(
          (donor) =>
      donor.latitude != null &&
          donor.longitude != null,
    )
        .map(
          (donor) {

        return Marker(
          point: LatLng(
            donor.latitude!,
            donor.longitude!,
          ),

          width: 55,

          height: 65,

          child: GestureDetector(
            onTap: () {
              _showDonorDetails(donor);
            },

            child: Column(
              children: [

                Container(
                  width: 44,
                  height: 44,

                  decoration:
                  BoxDecoration(
                    color: primaryRed,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 8,
                        offset:
                        const Offset(
                          0,
                          3,
                        ),
                        color:
                        Colors.black26,
                      ),
                    ],
                  ),

                  child: const Icon(
                    Icons.person,
                    color: Colors.white,
                    size: 25,
                  ),
                ),

                const Icon(
                  Icons.arrow_drop_down,
                  color: primaryRed,
                  size: 20,
                ),
              ],
            ),
          ),
        );
      },
    )
        .toList();
  }

  // ==========================================
  // SHOW DONOR DETAILS
  // ==========================================

  void _showDonorDetails(
      DonorLocationModel donor) {

    final distance =
    _getDonorDistance(donor);

    showModalBottomSheet(
      context: context,

      backgroundColor:
      Colors.transparent,

      isScrollControlled: true,

      builder: (context) {

        return Container(

          padding:
          const EdgeInsets.all(20),

          decoration:
          const BoxDecoration(
            color: Colors.white,

            borderRadius:
            BorderRadius.vertical(
              top: Radius.circular(28),
            ),
          ),

          child: SafeArea(

            child: Column(
              mainAxisSize:
              MainAxisSize.min,

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                // --------------------------------
                // HEADER
                // --------------------------------

                Row(

                  children: [

                    Container(

                      width: 52,
                      height: 52,

                      decoration:
                      const BoxDecoration(
                        color: softRed,
                        shape: BoxShape.circle,
                      ),

                      child: const Icon(
                        Icons.person,
                        color: primaryRed,
                        size: 28,
                      ),
                    ),

                    const SizedBox(
                      width: 14,
                    ),

                    Expanded(

                      child: Column(

                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          Text(
                            donor.fullName,

                            style:
                            const TextStyle(
                              fontSize: 20,
                              fontWeight:
                              FontWeight.w700,
                              color:
                              Colors.black87,
                            ),
                          ),

                          const SizedBox(
                            height: 4,
                          ),

                          Text(
                            "Blood Donor",
                            style:
                            TextStyle(
                              fontSize: 13,
                              color:
                              Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(

                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),

                      decoration:
                      BoxDecoration(
                        color: softRed,

                        borderRadius:
                        BorderRadius.circular(
                          12,
                        ),
                      ),

                      child: Text(

                        _formatBloodGroup(
                          donor.bloodGroup,
                        ),

                        style:
                        const TextStyle(
                          color: primaryRed,
                          fontWeight:
                          FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(
                  height: 20,
                ),

                // --------------------------------
                // DETAILS
                // --------------------------------

                _buildDetailRow(
                  Icons.location_city,
                  "City",
                  donor.city,
                ),

                const SizedBox(
                  height: 12,
                ),

                _buildDetailRow(
                  Icons.route,
                  "Distance",
                  "${distance.toStringAsFixed(1)} km",
                ),

                const SizedBox(
                  height: 12,
                ),

                _buildDetailRow(
                  Icons.check_circle,
                  "Eligibility",
                  donor.eligible
                      ? "Eligible"
                      : "Not Eligible",
                ),

                const SizedBox(
                  height: 22,
                ),

                // --------------------------------
                // CLOSE BUTTON
                // --------------------------------

                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton(

                    onPressed: () {
                      Navigator.pop(context);
                    },

                    style:
                    ElevatedButton.styleFrom(
                      backgroundColor:
                      primaryRed,

                      foregroundColor:
                      Colors.white,

                      padding:
                      const EdgeInsets.symmetric(
                        vertical: 15,
                      ),

                      shape:
                      RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(
                          14,
                        ),
                      ),
                    ),

                    child: const Text(
                      "Close",
                      style:
                      TextStyle(
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ==========================================
  // DETAIL ROW
  // ==========================================

  Widget _buildDetailRow(
      IconData icon,
      String title,
      String value,
      ) {

    return Row(

      children: [

        Icon(
          icon,
          color: primaryRed,
          size: 21,
        ),

        const SizedBox(
          width: 12,
        ),

        Text(
          title,
          style:
          TextStyle(
            color:
            Colors.grey.shade600,
            fontSize: 14,
          ),
        ),

        const Spacer(),

        Text(
          value,
          style:
          const TextStyle(
            fontWeight:
            FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  // ==========================================
  // FILTER PANEL
  // ==========================================

  Widget _buildFilterPanel() {

    return Container(

      margin:
      const EdgeInsets.fromLTRB(
        16,
        12,
        16,
        0,
      ),

      padding:
      const EdgeInsets.all(16),

      decoration:
      BoxDecoration(
        color: Colors.white,

        borderRadius:
        BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color:
            Colors.black.withOpacity(
              0.08,
            ),
            blurRadius: 12,
            offset:
            const Offset(0, 4),
          ),
        ],
      ),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          // --------------------------------
          // FILTER HEADER
          // --------------------------------

          Row(

            children: [

              Container(

                width: 38,
                height: 38,

                decoration:
                const BoxDecoration(
                  color: softRed,
                  shape: BoxShape.circle,
                ),

                child: const Icon(
                  Icons.filter_alt_outlined,
                  color: primaryRed,
                  size: 21,
                ),
              ),

              const SizedBox(
                width: 10,
              ),

              const Expanded(

                child: Text(
                  "Find Blood Donors",
                  style:
                  TextStyle(
                    fontSize: 17,
                    fontWeight:
                    FontWeight.w700,
                  ),
                ),
              ),

              Text(
                "${_filteredDonors.length} found",
                style:
                const TextStyle(
                  color: primaryRed,
                  fontWeight:
                  FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ),

          const SizedBox(
            height: 16,
          ),

          // --------------------------------
          // BLOOD GROUP
          // --------------------------------

          const Text(
            "Blood Group",
            style:
            TextStyle(
              fontSize: 13,
              fontWeight:
              FontWeight.w600,
            ),
          ),

          const SizedBox(
            height: 8,
          ),

          SizedBox(

            height: 42,

            child: ListView.separated(

              scrollDirection:
              Axis.horizontal,

              itemCount:
              _bloodGroups.length,

              separatorBuilder:
                  (_, __) =>
              const SizedBox(
                width: 8,
              ),

              itemBuilder:
                  (context, index) {

                final group =
                _bloodGroups[index];

                final isSelected =
                    group ==
                        _selectedBloodGroup;

                return ChoiceChip(

                  label: Text(
                    group == "ALL"
                        ? "All"
                        : _formatBloodGroup(
                      group,
                    ),
                  ),

                  selected:
                  isSelected,

                  selectedColor:
                  primaryRed,

                  backgroundColor:
                  Colors.grey.shade100,

                  labelStyle:
                  TextStyle(
                    color: isSelected
                        ? Colors.white
                        : Colors.black87,
                    fontWeight:
                    FontWeight.w600,
                  ),

                  onSelected: (_) {

                    setState(() {

                      _selectedBloodGroup =
                          group;
                    });

                    _applyFilters();
                  },
                );
              },
            ),
          ),

          const SizedBox(
            height: 18,
          ),

          // --------------------------------
          // DISTANCE
          // --------------------------------

          Row(

            children: [

              const Text(
                "Search Radius",
                style:
                TextStyle(
                  fontSize: 13,
                  fontWeight:
                  FontWeight.w600,
                ),
              ),

              const Spacer(),

              Container(

                padding:
                const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),

                decoration:
                BoxDecoration(
                  color: softRed,
                  borderRadius:
                  BorderRadius.circular(
                    8,
                  ),
                ),

                child: Text(
                  "${_selectedRadius.toInt()} km",
                  style:
                  const TextStyle(
                    color: primaryRed,
                    fontWeight:
                    FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),

          Slider(

            value:
            _selectedRadius,

            min: 5,

            max: 100,

            divisions: 19,

            activeColor:
            primaryRed,

            inactiveColor:
            Colors.grey.shade300,

            onChanged: (value) {

              setState(() {

                _selectedRadius =
                    value;
              });

              _applyFilters();
            },
          ),
        ],
      ),
    );
  }

  // ==========================================
  // LOADING UI
  // ==========================================

  Widget _buildLoadingScreen() {

    return const Center(

      child: CircularProgressIndicator(
        color: primaryRed,
      ),
    );
  }

  // ==========================================
  // ERROR UI
  // ==========================================

  Widget _buildErrorScreen() {

    return Center(

      child: Padding(

        padding:
        const EdgeInsets.all(24),

        child: Column(

          mainAxisSize:
          MainAxisSize.min,

          children: [

            Container(

              width: 70,
              height: 70,

              decoration:
              const BoxDecoration(
                color: softRed,
                shape: BoxShape.circle,
              ),

              child: const Icon(
                Icons.location_off,
                color: primaryRed,
                size: 34,
              ),
            ),

            const SizedBox(
              height: 18,
            ),

            const Text(
              "Unable to load map",
              style:
              TextStyle(
                fontSize: 19,
                fontWeight:
                FontWeight.w700,
              ),
            ),

            const SizedBox(
              height: 8,
            ),

            Text(
              _errorMessage ??
                  "Something went wrong.",
              textAlign:
              TextAlign.center,
              style:
              TextStyle(
                color:
                Colors.grey.shade600,
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            ElevatedButton.icon(

              onPressed:
              _initializeMap,

              icon:
              const Icon(
                Icons.refresh,
              ),

              label:
              const Text(
                "Try Again",
              ),

              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                primaryRed,
                foregroundColor:
                Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // BUILD
  // ==========================================

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      backgroundColor:
      backgroundColor,

      appBar: AppBar(

        backgroundColor:
        primaryRed,

        foregroundColor:
        Colors.white,

        elevation: 0,

        title: const Text(
          "Donor Map",
          style:
          TextStyle(
            fontWeight:
            FontWeight.w700,
          ),
        ),

        actions: [

          IconButton(

            onPressed:
            _refreshMap,

            icon:
            _isRefreshing
                ? const SizedBox(
              width: 20,
              height: 20,
              child:
              CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              ),
            )
                : const Icon(
              Icons.refresh,
            ),
          ),
        ],
      ),

      body: _isLoading
          ? _buildLoadingScreen()
          : _errorMessage != null
          ? _buildErrorScreen()
          : _buildMapBody(),
    );
  }

  // ==========================================
  // MAP BODY
  // ==========================================

  Widget _buildMapBody() {

    if (_hospitalLocation == null) {

      return _buildErrorScreen();
    }

    return Stack(

      children: [

        // ======================================
        // MAP
        // ======================================

        FlutterMap(

          mapController:
          _mapController,

          options: MapOptions(

            initialCenter:
            _hospitalLocation!,

            initialZoom:
            12.5,

            minZoom:
            5,

            maxZoom:
            18,
          ),

          children: [

            // ----------------------------------
            // OPEN STREET MAP
            // ----------------------------------

            TileLayer(

              urlTemplate:
              "https://tile.openstreetmap.org/{z}/{x}/{y}.png",

              userAgentPackageName:
              "com.smartblood.app",
            ),

            // ----------------------------------
            // HOSPITAL LOCATION
            // ----------------------------------

            MarkerLayer(

              markers: [

                Marker(

                  point:
                  _hospitalLocation!,

                  width: 65,

                  height: 65,

                  child: Container(

                    decoration:
                    BoxDecoration(
                      color:
                      darkRed,
                      shape:
                      BoxShape.circle,
                      border:
                      Border.all(
                        color:
                        Colors.white,
                        width: 3,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color:
                          Colors.black26,
                          blurRadius:
                          8,
                        ),
                      ],
                    ),

                    child:
                    const Icon(
                      Icons.local_hospital,
                      color:
                      Colors.white,
                      size:
                      30,
                    ),
                  ),
                ),
              ],
            ),

            // ----------------------------------
            // DONOR MARKERS
            // ----------------------------------

            MarkerLayer(

              markers:
              _buildDonorMarkers(),
            ),
          ],
        ),

        // ======================================
        // FILTER PANEL
        // ======================================

        Positioned(

          top: 0,

          left: 0,

          right: 0,

          child:
          _buildFilterPanel(),
        ),

        // ======================================
        // CURRENT LOCATION BUTTON
        // ======================================

        Positioned(

          right: 16,

          bottom: 90,

          child: FloatingActionButton(

            heroTag:
            "hospital_location_button",

            backgroundColor:
            Colors.white,

            foregroundColor:
            primaryRed,

            elevation: 5,

            onPressed:
            _moveToHospital,

            child:
            const Icon(
              Icons.my_location,
            ),
          ),
        ),

        // ======================================
        // DONOR COUNT
        // ======================================

        Positioned(

          left: 16,

          bottom: 20,

          child: Container(

            padding:
            const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 10,
            ),

            decoration:
            BoxDecoration(
              color:
              Colors.white,

              borderRadius:
              BorderRadius.circular(
                14,
              ),

              boxShadow: [
                BoxShadow(
                  color:
                  Colors.black12,
                  blurRadius:
                  8,
                ),
              ],
            ),

            child: Row(

              children: [

                const Icon(
                  Icons.people,
                  color:
                  primaryRed,
                  size: 20,
                ),

                const SizedBox(
                  width: 7,
                ),

                Text(
                  "${_filteredDonors.length} eligible donors",
                  style:
                  const TextStyle(
                    fontWeight:
                    FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}