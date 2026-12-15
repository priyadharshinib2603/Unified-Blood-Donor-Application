import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/admin_donor_model.dart';
import '../presentation/providers/admin_donor_provider.dart';

class AdminDonorDetailScreen extends StatefulWidget {
  final int donorId;

  const AdminDonorDetailScreen({
    super.key,
    required this.donorId,
  });

  @override
  State<AdminDonorDetailScreen> createState() =>
      _AdminDonorDetailScreenState();
}

class _AdminDonorDetailScreenState
    extends State<AdminDonorDetailScreen> {

  static const Color primaryRed =
  Color(0xffC62828);

  static const Color backgroundColor =
  Color(0xffF7F8FA);

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<AdminDonorProvider>()
          .getDonorById(widget.donorId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        backgroundColor: primaryRed,
        foregroundColor: Colors.white,
        elevation: 0,

        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Donor Profile",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 2),
            Text(
              "View and manage donor",
              style: TextStyle(
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),

      body: Consumer<AdminDonorProvider>(
        builder: (
            context,
            provider,
            child,
            ) {

          if (provider.isUpdating &&
              provider.selectedDonor == null) {
            return const Center(
              child: CircularProgressIndicator(
                color: primaryRed,
              ),
            );
          }

          if (provider.errorMessage != null &&
              provider.selectedDonor == null) {
            return _buildError(
              context,
              provider,
            );
          }

          final donor =
              provider.selectedDonor;

          if (donor == null) {
            return const Center(
              child: Text(
                "Donor details not available.",
              ),
            );
          }

          return RefreshIndicator(
            color: primaryRed,

            onRefresh: () async {
              await provider.getDonorById(
                widget.donorId,
              );
            },

            child: ListView(
              physics:
              const AlwaysScrollableScrollPhysics(),

              padding:
              const EdgeInsets.all(16),

              children: [

                // ==================================================
                // DONOR HEADER
                // ==================================================

                _buildDonorHeader(donor),

                const SizedBox(height: 16),

                // ==================================================
                // ACCOUNT STATUS
                // ==================================================

                _buildAccountStatusCard(
                  context,
                  donor,
                  provider,
                ),

                const SizedBox(height: 12),

                // ==================================================
                // DONOR STATUS
                // ==================================================

                _buildDonorStatusCard(
                  context,
                  donor,
                  provider,
                ),

                const SizedBox(height: 12),

                // ==================================================
                // PERSONAL INFORMATION
                // ==================================================

                _buildSection(
                  title: "Personal Information",
                  icon: Icons.person_outline,
                  children: [
                    _infoRow(
                      "Full Name",
                      donor.fullName,
                    ),
                    _infoRow(
                      "Age",
                      donor.age?.toString(),
                    ),
                    _infoRow(
                      "Gender",
                      donor.gender,
                    ),
                    _infoRow(
                      "Blood Group",
                      _formatBloodGroup(
                        donor.bloodGroup,
                      ),
                    ),
                    _infoRow(
                      "Phone Number",
                      donor.phoneNumber,
                    ),
                    _infoRow(
                      "Email",
                      donor.email,
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // ==================================================
                // LOCATION
                // ==================================================

                _buildSection(
                  title: "Location",
                  icon: Icons.location_on_outlined,
                  children: [
                    _infoRow(
                      "City",
                      donor.city,
                    ),
                    _infoRow(
                      "District",
                      donor.district,
                    ),
                    _infoRow(
                      "State",
                      donor.state,
                    ),
                    _infoRow(
                      "Pincode",
                      donor.pincode,
                    ),
                    _infoRow(
                      "Latitude",
                      donor.latitude?.toString(),
                    ),
                    _infoRow(
                      "Longitude",
                      donor.longitude?.toString(),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // ==================================================
                // MEDICAL INFORMATION
                // ==================================================

                _buildSection(
                  title: "Medical Information",
                  icon: Icons.medical_information_outlined,
                  children: [
                    _infoRow(
                      "Weight",
                      donor.weight != null
                          ? "${donor.weight} kg"
                          : null,
                    ),
                    _infoRow(
                      "Hemoglobin",
                      donor.hemoglobinLevel != null
                          ? "${donor.hemoglobinLevel} g/dL"
                          : null,
                    ),
                    _infoRow(
                      "Last Donation",
                      donor.lastDonationDate,
                    ),
                    _infoRow(
                      "Eligible",
                      _boolText(
                        donor.eligible,
                      ),
                    ),
                    _infoRow(
                      "Eligibility Reason",
                      donor.eligibilityReason,
                    ),
                    _infoRow(
                      "Available",
                      _boolText(
                        donor.available,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // ==================================================
                // DONATION STATISTICS
                // ==================================================

                _buildSection(
                  title: "Donation Statistics",
                  icon: Icons.bloodtype_outlined,
                  children: [
                    _infoRow(
                      "Total Donations",
                      donor.totalDonations
                          ?.toString(),
                    ),
                    _infoRow(
                      "Successful Donations",
                      donor.successfulDonations
                          ?.toString(),
                    ),
                    _infoRow(
                      "Requests Accepted",
                      donor.totalRequestsAccepted
                          ?.toString(),
                    ),
                    _infoRow(
                      "Requests Rejected",
                      donor.totalRequestsRejected
                          ?.toString(),
                    ),
                    _infoRow(
                      "Cancelled Requests",
                      donor.cancelledRequests
                          ?.toString(),
                    ),
                    _infoRow(
                      "Emergency Responses",
                      donor.emergencyResponses
                          ?.toString(),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // ==================================================
                // AI INFORMATION
                // ==================================================

                _buildSection(
                  title: "AI Information",
                  icon: Icons.auto_awesome_outlined,
                  children: [
                    _infoRow(
                      "AI Enabled",
                      _boolText(
                        donor.aiEnabled,
                      ),
                    ),
                    _infoRow(
                      "Reliability Score",
                      donor.reliabilityScore
                          ?.toString(),
                    ),
                    _infoRow(
                      "Response Rate",
                      donor.responseRate
                          ?.toString(),
                    ),
                    _infoRow(
                      "Average Response Time",
                      donor.averageResponseTime
                          ?.toString(),
                    ),
                    _infoRow(
                      "Total Logins",
                      donor.totalLogins
                          ?.toString(),
                    ),
                  ],
                ),

                const SizedBox(height: 24),
              ],
            ),
          );
        },
      ),
    );
  }

  // ==========================================================
  // DONOR HEADER
  // ==========================================================

  Widget _buildDonorHeader(
      AdminDonorModel donor,
      ) {

    return Card(
      elevation: 0,

      color: Colors.white,

      shape: RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(18),

        side: BorderSide(
          color: Colors.grey.shade200,
        ),
      ),

      child: Padding(
        padding:
        const EdgeInsets.all(20),

        child: Column(
          children: [

            Container(
              height: 80,
              width: 80,

              decoration: BoxDecoration(
                color:
                const Color(0xffFDECEC),

                borderRadius:
                BorderRadius.circular(22),
              ),

              child: Center(
                child: Text(
                  _formatBloodGroup(
                    donor.bloodGroup,
                  ),
                  textAlign:
                  TextAlign.center,

                  style:
                  const TextStyle(
                    color: primaryRed,
                    fontSize: 16,
                    fontWeight:
                    FontWeight.w800,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 14),

            Text(
              donor.fullName ??
                  "Unknown Donor",

              textAlign:
              TextAlign.center,

              style: const TextStyle(
                fontSize: 22,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              donor.email ??
                  "Email unavailable",

              textAlign:
              TextAlign.center,

              style: TextStyle(
                color:
                Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 14),

            Row(
              mainAxisAlignment:
              MainAxisAlignment.center,

              children: [

                _smallStatusChip(
                  donor.active == true
                      ? "Donor Active"
                      : "Donor Inactive",

                  donor.active == true,
                ),

                const SizedBox(width: 8),

                _smallStatusChip(
                  donor.enabled
                      ? "Account Active"
                      : "Account Disabled",

                  donor.enabled,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // ACCOUNT STATUS
  // ==========================================================

  Widget _buildAccountStatusCard(
      BuildContext context,
      AdminDonorModel donor,
      AdminDonorProvider provider,
      ) {

    final bool enabled =
        donor.enabled;

    return _managementCard(
      title: "Account Status",
      icon: Icons.lock_outline,

      status:
      enabled
          ? "ACTIVE"
          : "DISABLED",

      statusActive:
      enabled,

      description:
      enabled
          ? "This donor can log in to the application."
          : "This donor cannot log in to the application.",

      buttonText:
      enabled
          ? "Deactivate Account"
          : "Activate Account",

      buttonIcon:
      enabled
          ? Icons.block
          : Icons.check_circle_outline,

      onPressed: provider.isUpdating
          ? null
          : () {
        _confirmAccountStatusChange(
          context,
          donor,
          provider,
        );
      },
    );
  }

  // ==========================================================
  // DONOR ACTIVE STATUS
  // ==========================================================

  Widget _buildDonorStatusCard(
      BuildContext context,
      AdminDonorModel donor,
      AdminDonorProvider provider,
      ) {

    final bool active =
        donor.active == true;

    return _managementCard(
      title: "Donor Status",
      icon: Icons.person_outline,

      status:
      active
          ? "ACTIVE"
          : "INACTIVE",

      statusActive:
      active,

      description:
      active
          ? "This donor profile is active."
          : "This donor profile is inactive.",

      buttonText:
      active
          ? "Deactivate Donor"
          : "Activate Donor",

      buttonIcon:
      active
          ? Icons.block
          : Icons.check_circle_outline,

      onPressed: provider.isUpdating
          ? null
          : () {
        _confirmDonorStatusChange(
          context,
          donor,
          provider,
        );
      },
    );
  }

  // ==========================================================
  // MANAGEMENT CARD
  // ==========================================================

  Widget _managementCard({
    required String title,
    required IconData icon,
    required String status,
    required bool statusActive,
    required String description,
    required String buttonText,
    required IconData buttonIcon,
    required VoidCallback? onPressed,
  }) {

    return Card(
      elevation: 0,

      color: Colors.white,

      shape: RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(18),

        side: BorderSide(
          color: Colors.grey.shade200,
        ),
      ),

      child: Padding(
        padding:
        const EdgeInsets.all(18),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            Row(
              children: [

                Icon(
                  icon,
                  color: primaryRed,
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Text(
                    title,
                    style:
                    const TextStyle(
                      fontSize: 17,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ),

                _smallStatusChip(
                  status,
                  statusActive,
                ),
              ],
            ),

            const SizedBox(height: 12),

            Text(
              description,
              style: TextStyle(
                fontSize: 13,
                color:
                Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 14),

            SizedBox(
              width: double.infinity,

              child: OutlinedButton.icon(
                onPressed: onPressed,

                icon: Icon(
                  buttonIcon,
                ),

                label: Text(
                  buttonText,
                ),

                style:
                OutlinedButton.styleFrom(
                  foregroundColor:
                  primaryRed,

                  side:
                  const BorderSide(
                    color: primaryRed,
                  ),

                  padding:
                  const EdgeInsets.symmetric(
                    vertical: 12,
                  ),

                  shape:
                  RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // CONFIRM ACCOUNT STATUS
  // ==========================================================

  Future<void> _confirmAccountStatusChange(
      BuildContext context,
      AdminDonorModel donor,
      AdminDonorProvider provider,
      ) async {

    final bool newStatus =
    !donor.enabled;

    final bool? confirmed =
    await showDialog<bool>(
      context: context,

      builder: (context) {
        return AlertDialog(
          title: Text(
            newStatus
                ? "Activate Account?"
                : "Deactivate Account?",
          ),

          content: Text(
            newStatus
                ? "This donor will be allowed to log in again."
                : "This donor will no longer be able to log in to the application.",
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  false,
                );
              },

              child:
              const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  true,
                );
              },

              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                primaryRed,
                foregroundColor:
                Colors.white,
              ),

              child: Text(
                newStatus
                    ? "Activate"
                    : "Deactivate",
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true) {
      return;
    }

    final bool success =
    await provider.updateAccountStatus(
      donor.id,
      newStatus,
    );

    if (!context.mounted) {
      return;
    }

    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(
          success
              ? newStatus
              ? "Donor account activated successfully."
              : "Donor account deactivated successfully."
              : "Unable to update donor account.",
        ),
      ),
    );
  }

  // ==========================================================
  // CONFIRM DONOR STATUS
  // ==========================================================

  Future<void> _confirmDonorStatusChange(
      BuildContext context,
      AdminDonorModel donor,
      AdminDonorProvider provider,
      ) async {

    final bool currentStatus =
        donor.active == true;

    final bool newStatus =
    !currentStatus;

    final bool? confirmed =
    await showDialog<bool>(
      context: context,

      builder: (context) {
        return AlertDialog(
          title: Text(
            newStatus
                ? "Activate Donor?"
                : "Deactivate Donor?",
          ),

          content: Text(
            newStatus
                ? "This donor profile will become active."
                : "This donor profile will become inactive in the donor system.",
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  false,
                );
              },

              child:
              const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  true,
                );
              },

              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                primaryRed,
                foregroundColor:
                Colors.white,
              ),

              child: Text(
                newStatus
                    ? "Activate"
                    : "Deactivate",
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true) {
      return;
    }

    final bool success =
    await provider.updateActiveStatus(
      donor.id,
      newStatus,
    );

    if (!context.mounted) {
      return;
    }

    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(
          success
              ? newStatus
              ? "Donor activated successfully."
              : "Donor deactivated successfully."
              : "Unable to update donor status.",
        ),
      ),
    );
  }

  // ==========================================================
  // SECTION
  // ==========================================================

  Widget _buildSection({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {

    return Card(
      elevation: 0,

      color: Colors.white,

      shape: RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(18),

        side: BorderSide(
          color: Colors.grey.shade200,
        ),
      ),

      child: Padding(
        padding:
        const EdgeInsets.all(18),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            Row(
              children: [

                Icon(
                  icon,
                  color: primaryRed,
                ),

                const SizedBox(width: 10),

                Text(
                  title,
                  style:
                  const TextStyle(
                    fontSize: 17,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            ...children,
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // INFO ROW
  // ==========================================================

  Widget _infoRow(
      String label,
      String? value,
      ) {

    return Padding(
      padding:
      const EdgeInsets.symmetric(
        vertical: 7,
      ),

      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          SizedBox(
            width: 145,

            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color:
                Colors.grey.shade600,
              ),
            ),
          ),

          Expanded(
            child: Text(
              value ??
                  "Not available",

              style:
              const TextStyle(
                fontSize: 13,
                fontWeight:
                FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // SMALL STATUS CHIP
  // ==========================================================

  Widget _smallStatusChip(
      String text,
      bool active,
      ) {

    return Container(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),

      decoration:
      BoxDecoration(
        color:
        active
            ? const Color(0xffE8F5E9)
            : const Color(0xffF5F5F5),

        borderRadius:
        BorderRadius.circular(8),
      ),

      child: Text(
        text,

        style: TextStyle(
          fontSize: 10,
          fontWeight:
          FontWeight.w700,

          color:
          active
              ? const Color(0xff2E7D32)
              : Colors.grey.shade700,
        ),
      ),
    );
  }

  // ==========================================================
  // ERROR
  // ==========================================================

  Widget _buildError(
      BuildContext context,
      AdminDonorProvider provider,
      ) {

    return Center(
      child: Padding(
        padding:
        const EdgeInsets.all(24),

        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            const Icon(
              Icons.error_outline,
              size: 60,
              color: primaryRed,
            ),

            const SizedBox(height: 16),

            const Text(
              "Unable to load donor details",

              style: TextStyle(
                fontSize: 18,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              provider.errorMessage ??
                  "Something went wrong.",
              textAlign:
              TextAlign.center,
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: () {
                provider.getDonorById(
                  widget.donorId,
                );
              },

              icon:
              const Icon(
                Icons.refresh,
              ),

              label:
              const Text("Retry"),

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

  // ==========================================================
  // HELPERS
  // ==========================================================

  String _boolText(bool? value) {
    if (value == null) {
      return "Not available";
    }

    return value ? "Yes" : "No";
  }

  String _formatBloodGroup(
      String? bloodGroup,
      ) {

    if (bloodGroup == null ||
        bloodGroup.isEmpty) {
      return "-";
    }

    return bloodGroup
        .replaceAll("_POSITIVE", "+")
        .replaceAll("_NEGATIVE", "-");
  }
}