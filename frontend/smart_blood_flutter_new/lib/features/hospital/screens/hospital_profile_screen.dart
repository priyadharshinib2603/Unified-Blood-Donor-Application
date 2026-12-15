import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/hospital_profile_provider.dart';

class HospitalProfileScreen extends StatelessWidget {
  const HospitalProfileScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) =>
      HospitalProfileProvider()..loadProfile(),
      child: Consumer<HospitalProfileProvider>(
        builder: (
            context,
            provider,
            child,
            ) {
          return Scaffold(
            backgroundColor: const Color(0xffF7F7F7),

            // ==========================================
            // APP BAR
            // ==========================================

            appBar: AppBar(
              backgroundColor: const Color(0xffC62828),
              foregroundColor: Colors.white,
              centerTitle: true,
              title: const Text(
                "Hospital Profile",
              ),
            ),

            body: _buildBody(provider),
          );
        },
      ),
    );
  }

  // ==========================================
  // BODY
  // ==========================================

  Widget _buildBody(
      HospitalProfileProvider provider,
      ) {
    // ==========================================
    // LOADING
    // ==========================================

    if (provider.isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: Color(0xffC62828),
        ),
      );
    }

    // ==========================================
    // ERROR
    // ==========================================

    if (provider.error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                color: Color(0xffC62828),
                size: 50,
              ),

              const SizedBox(height: 16),

              const Text(
                "Unable to load hospital profile",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                provider.error!,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  provider.loadProfile();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                  const Color(0xffC62828),
                  foregroundColor: Colors.white,
                ),
                child: const Text(
                  "Retry",
                ),
              ),
            ],
          ),
        ),
      );
    }

    // ==========================================
    // PROFILE NOT AVAILABLE
    // ==========================================

    final profile = provider.profile;

    if (profile == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.local_hospital_outlined,
              color: Color(0xffC62828),
              size: 50,
            ),

            const SizedBox(height: 16),

            const Text(
              "Hospital profile not available.",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                provider.loadProfile();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor:
                const Color(0xffC62828),
                foregroundColor: Colors.white,
              ),
              child: const Text(
                "Retry",
              ),
            ),
          ],
        ),
      );
    }

    // ==========================================
    // PROFILE CONTENT
    // ==========================================

    return RefreshIndicator(
      color: const Color(0xffC62828),
      onRefresh: provider.loadProfile,
      child: SingleChildScrollView(
        physics:
        const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ==================================
            // HOSPITAL HEADER
            // ==================================

            _buildHeader(profile),

            const SizedBox(height: 16),

            // ==================================
            // BASIC INFORMATION
            // ==================================

            _buildSection(
              title: "Basic Information",
              icon: Icons.local_hospital,
              children: [
                _profileItem(
                  Icons.business,
                  "Hospital Name",
                  profile.hospitalName,
                ),

                _profileItem(
                  Icons.category,
                  "Hospital Type",
                  profile.hospitalType,
                ),

                _profileItem(
                  Icons.badge,
                  "License Number",
                  profile.licenseNumber,
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ==================================
            // CONTACT INFORMATION
            // ==================================

            _buildSection(
              title: "Contact Information",
              icon: Icons.contact_phone,
              children: [
                _profileItem(
                  Icons.email,
                  "Email",
                  profile.email,
                ),

                _profileItem(
                  Icons.phone,
                  "Phone Number",
                  profile.phoneNumber,
                ),

                _profileItem(
                  Icons.emergency,
                  "Emergency Contact",
                  profile.emergencyContact,
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ==================================
            // ADDRESS INFORMATION
            // ==================================

            _buildSection(
              title: "Address",
              icon: Icons.location_on,
              children: [
                _profileItem(
                  Icons.home,
                  "Address",
                  profile.address,
                ),

                _profileItem(
                  Icons.location_city,
                  "City",
                  profile.city,
                ),

                _profileItem(
                  Icons.map,
                  "District",
                  profile.district,
                ),

                _profileItem(
                  Icons.public,
                  "State",
                  profile.state,
                ),

                _profileItem(
                  Icons.pin_drop,
                  "Pincode",
                  profile.pincode,
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ==================================
            // HOSPITAL FACILITIES
            // ==================================

            _buildSection(
              title: "Hospital Facilities",
              icon: Icons.medical_services,
              children: [
                _booleanItem(
                  "Trauma Center",
                  profile.traumaCenter,
                ),

                _booleanItem(
                  "ICU Available",
                  profile.icuAvailable,
                ),

                _booleanItem(
                  "Organ Donation Center",
                  profile.organDonationCenter,
                ),

                _booleanItem(
                  "Accepts Emergency Requests",
                  profile.acceptsEmergencyRequests,
                ),

                _booleanItem(
                  "24 × 7 Available",
                  profile.is24x7Available,
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ==================================
            // CAPACITY
            // ==================================

            _buildSection(
              title: "Capacity",
              icon: Icons.bed,
              children: [
                _profileItem(
                  Icons.bed,
                  "Total Beds",
                  profile.totalBeds.toString(),
                ),

                _profileItem(
                  Icons.local_hospital,
                  "ICU Beds",
                  profile.icuBeds.toString(),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ==================================
            // GPS LOCATION
            // ==================================

            _buildSection(
              title: "GPS Location",
              icon: Icons.gps_fixed,
              children: [
                _profileItem(
                  Icons.explore,
                  "Latitude",
                  profile.latitude.toString(),
                ),

                _profileItem(
                  Icons.explore,
                  "Longitude",
                  profile.longitude.toString(),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ==================================
            // STATUS
            // ==================================

            _buildSection(
              title: "Hospital Status",
              icon: Icons.verified,
              children: [
                _statusItem(
                  "Hospital Status",
                  profile.hospitalStatus,
                ),

                _statusItem(
                  "Verification Status",
                  profile.verificationStatus,
                ),

                _booleanItem(
                  "Active",
                  profile.active,
                ),
              ],
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // HOSPITAL HEADER
  // ==========================================

  Widget _buildHeader(dynamic profile) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 36,
              backgroundColor: Color(0xffFDECEA),
              child: Icon(
                Icons.local_hospital,
                color: Color(0xffC62828),
                size: 38,
              ),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    profile.hospitalName,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    profile.hospitalType,
                    style: const TextStyle(
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    profile.verificationStatus,
                    style: const TextStyle(
                      color: Color(0xffC62828),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // SECTION CARD
  // ==========================================

  Widget _buildSection({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  color: const Color(0xffC62828),
                ),

                const SizedBox(width: 10),

                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            const Divider(),

            ...children,
          ],
        ),
      ),
    );
  }

  // ==========================================
  // PROFILE ITEM
  // ==========================================

  Widget _profileItem(
      IconData icon,
      String title,
      String value,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 9,
      ),
      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 21,
            color: Colors.grey.shade600,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  value.isEmpty
                      ? "Not provided"
                      : value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // BOOLEAN ITEM
  // ==========================================

  Widget _booleanItem(
      String title,
      bool value,
      ) {
    return ListTile(
      contentPadding: EdgeInsets.zero,

      title: Text(title),

      trailing: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 5,
        ),
        decoration: BoxDecoration(
          color: value
              ? Colors.green.shade50
              : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          value ? "Available" : "No",
          style: TextStyle(
            color: value
                ? Colors.green
                : Colors.grey,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // ==========================================
  // STATUS ITEM
  // ==========================================

  Widget _statusItem(
      String title,
      String value,
      ) {
    return ListTile(
      contentPadding: EdgeInsets.zero,

      title: Text(title),

      trailing: Text(
        value.isEmpty
            ? "Not available"
            : value,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Color(0xffC62828),
        ),
      ),
    );
  }
}