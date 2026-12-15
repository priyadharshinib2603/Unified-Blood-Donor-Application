import 'package:flutter/material.dart';

import 'package:smart_blood_flutter_new/features/donors/widgets/donor_bottom_navigation.dart';

import '../models/emergency_request_model.dart';
import '../services/emergency_api_service.dart';
import '../../donors/services/donor_profile_api_service.dart';
import '../widgets/emergency_request_card.dart';
import 'emergency_request_detail_screen.dart';

class EmergencyRequestsScreen extends StatefulWidget {
  const EmergencyRequestsScreen({
    super.key,
  });

  @override
  State<EmergencyRequestsScreen> createState() =>
      _EmergencyRequestsScreenState();
}

class _EmergencyRequestsScreenState
    extends State<EmergencyRequestsScreen> {

  // ==========================================================
  // API SERVICES
  // ==========================================================

  final EmergencyApiService _emergencyApiService =
  EmergencyApiService();

  final DonorProfileApiService _donorProfileApiService =
  DonorProfileApiService();

  // ==========================================================
  // STATE
  // ==========================================================

  bool isLoading = true;

  String? errorMessage;

  List<EmergencyRequestModel> requests = [];

  // ==========================================================
  // LOGGED-IN DONOR ID
  // ==========================================================
  //
  // This is loaded from:
  // GET /donors/profile
  //
  // No hardcoded donor ID is used.
  // ==========================================================

  int donorId = 0;

  // ==========================================================
  // INIT
  // ==========================================================

  @override
  void initState() {
    super.initState();

    loadDonorAndRequests();
  }

  // ==========================================================
  // LOAD DONOR PROFILE + EMERGENCY REQUESTS
  // ==========================================================

  Future<void> loadDonorAndRequests() async {

    if (mounted) {
      setState(() {
        isLoading = true;
        errorMessage = null;
      });
    }

    try {

      // ======================================================
      // STEP 1:
      // GET LOGGED-IN DONOR PROFILE
      // ======================================================

      debugPrint(
        "==========================================",
      );

      debugPrint(
        "LOADING LOGGED-IN DONOR PROFILE",
      );

      debugPrint(
        "==========================================",
      );

      final donorProfile =
      await _donorProfileApiService.getProfile();

      // ======================================================
      // CHECK MOUNTED
      // ======================================================

      if (!mounted) return;

      // ======================================================
      // SAVE DONOR ID
      // ======================================================

      setState(() {
        donorId = donorProfile.id;
      });

      debugPrint(
        "Logged-in Donor ID: $donorId",
      );

      // ======================================================
      // STEP 2:
      // LOAD EMERGENCY REQUESTS
      // ======================================================

      await loadRequests();

    } catch (e) {

      debugPrint(
        "Failed to load donor profile: $e",
      );

      if (!mounted) return;

      setState(() {
        isLoading = false;
        errorMessage = e.toString();
      });
    }
  }

  // ==========================================================
  // LOAD EMERGENCY REQUESTS
  // ==========================================================

  Future<void> loadRequests() async {

    if (mounted) {
      setState(() {
        isLoading = true;
        errorMessage = null;
      });
    }

    try {

      // ======================================================
      // GET REQUESTS FROM API
      // ======================================================

      final List<EmergencyRequestModel> loadedRequests =
      await _emergencyApiService.getEmergencyRequests();

      // ======================================================
      // CHECK MOUNTED
      // ======================================================

      if (!mounted) return;

      // ======================================================
      // UPDATE STATE
      // ======================================================

      setState(() {
        requests = loadedRequests;
        isLoading = false;
        errorMessage = null;
      });

      debugPrint(
        "Loaded ${loadedRequests.length} emergency requests.",
      );

    } catch (e) {

      debugPrint(
        "Unable to load emergency requests: $e",
      );

      if (!mounted) return;

      setState(() {
        isLoading = false;
        errorMessage = e.toString();
      });
    }
  }

  // ==========================================================
  // REFRESH
  // ==========================================================

  Future<void> refreshRequests() async {
    await loadRequests();
  }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // ======================================================
      // APP BAR
      // ======================================================

      appBar: AppBar(
        title: const Text(
          "Emergency Requests",
        ),
        centerTitle: true,
      ),

      // ======================================================
      // BODY
      // ======================================================

      body: RefreshIndicator(
        onRefresh: refreshRequests,
        child: _buildBody(),
      ),

      // ======================================================
      // BOTTOM NAVIGATION
      // ======================================================

      bottomNavigationBar:
      const DonorBottomNavigation(
        currentIndex: 1,
      ),
    );
  }

  // ==========================================================
  // BODY
  // ==========================================================

  Widget _buildBody() {

    // --------------------------------------------------------
    // LOADING
    // --------------------------------------------------------

    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    // --------------------------------------------------------
    // ERROR
    // --------------------------------------------------------

    if (errorMessage != null) {
      return ListView(
        physics:
        const AlwaysScrollableScrollPhysics(),
        children: [

          const SizedBox(
            height: 150,
          ),

          const Icon(
            Icons.cloud_off,
            size: 80,
            color: Colors.grey,
          ),

          const SizedBox(
            height: 20,
          ),

          const Center(
            child: Text(
              "Unable to Load Emergency Requests",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(
            height: 10,
          ),

          Padding(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 30,
            ),
            child: Text(
              errorMessage!,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.grey,
              ),
            ),
          ),

          const SizedBox(
            height: 30,
          ),

          Padding(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 20,
            ),
            child: ElevatedButton.icon(
              onPressed: loadDonorAndRequests,

              icon: const Icon(
                Icons.refresh,
              ),

              label: const Text(
                "Retry",
              ),
            ),
          ),
        ],
      );
    }

    // --------------------------------------------------------
    // EMPTY
    // --------------------------------------------------------

    if (requests.isEmpty) {
      return ListView(
        physics:
        const AlwaysScrollableScrollPhysics(),
        children: const [

          SizedBox(
            height: 180,
          ),

          Icon(
            Icons.bloodtype_outlined,
            size: 80,
            color: Colors.grey,
          ),

          SizedBox(
            height: 20,
          ),

          Center(
            child: Text(
              "No Active Emergency Requests",
              style: TextStyle(
                fontSize: 18,
              ),
            ),
          ),
        ],
      );
    }

    // --------------------------------------------------------
    // REQUEST LIST
    // --------------------------------------------------------

    return ListView.builder(
      physics:
      const AlwaysScrollableScrollPhysics(),

      itemCount: requests.length,

      itemBuilder: (context, index) {

        final EmergencyRequestModel request =
        requests[index];

        return EmergencyRequestCard(
          request: request,

          onTap: () {

            Navigator.push(
              context,

              MaterialPageRoute(
                builder: (_) =>
                    EmergencyRequestDetailScreen(
                      request: request,

                      // ==================================================
                      // LOGGED-IN DONOR ID
                      // ==================================================

                      donorId: donorId,
                    ),
              ),
            );
          },
        );
      },
    );
  }
}