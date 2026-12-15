import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/admin_hospital_model.dart';
import '../presentation/providers/admin_hospital_provider.dart';


// ==========================================================
// ADMIN HOSPITAL MANAGEMENT SCREEN
// ==========================================================

class AdminHospitalManagementScreen extends StatelessWidget {
  const AdminHospitalManagementScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) =>
      AdminHospitalProvider()..loadHospitals(),

      child: const _AdminHospitalManagementView(),
    );
  }
}


// ==========================================================
// HOSPITAL MANAGEMENT VIEW
// ==========================================================

class _AdminHospitalManagementView
    extends StatefulWidget {
  const _AdminHospitalManagementView();

  @override
  State<_AdminHospitalManagementView> createState() =>
      _AdminHospitalManagementViewState();
}


// ==========================================================
// STATE
// ==========================================================

class _AdminHospitalManagementViewState
    extends State<_AdminHospitalManagementView> {

  // ==========================================================
  // COLORS
  // ==========================================================

  static const Color primaryRed =
  Color(0xffC62828);

  static const Color darkRed =
  Color(0xff8E0000);

  static const Color backgroundColor =
  Color(0xffF7F8FA);


  // ==========================================================
  // SEARCH CONTROLLER
  // ==========================================================

  final TextEditingController _searchController =
  TextEditingController();


  // ==========================================================
  // DISPOSE
  // ==========================================================

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }


  // ==========================================================
  // SEARCH
  // ==========================================================

  void _searchHospitals(
      String value,
      ) {

    context
        .read<AdminHospitalProvider>()
        .searchHospitals(value);
  }


  // ==========================================================
  // REFRESH
  // ==========================================================

  Future<void> _refresh() async {
    await context
        .read<AdminHospitalProvider>()
        .loadHospitals();
  }


  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: backgroundColor,

      // ========================================================
      // APP BAR
      // ========================================================

      appBar: AppBar(
        elevation: 0,
        backgroundColor: primaryRed,
        foregroundColor: Colors.white,

        title: const Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            Text(
              "Hospital Management",

              style: TextStyle(
                fontSize: 20,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            SizedBox(height: 2),

            Text(
              "Manage registered hospitals",

              style: TextStyle(
                fontSize: 11,
              ),
            ),
          ],
        ),

        actions: [

          IconButton(
            tooltip: "Refresh",

            onPressed: _refresh,

            icon: const Icon(
              Icons.refresh_rounded,
            ),
          ),

          const SizedBox(width: 8),
        ],
      ),


      // ========================================================
      // BODY
      // ========================================================

      body: Consumer<AdminHospitalProvider>(
        builder: (
            context,
            provider,
            child,
            ) {

          // ====================================================
          // SEARCH + FILTERS
          // ====================================================

          return Column(
            children: [

              // ==================================================
              // SEARCH SECTION
              // ==================================================

              Container(
                color: Colors.white,

                padding:
                const EdgeInsets.fromLTRB(
                  16,
                  16,
                  16,
                  12,
                ),

                child: Column(
                  children: [

                    TextField(
                      controller:
                      _searchController,

                      onChanged:
                      _searchHospitals,

                      decoration:
                      InputDecoration(
                        hintText:
                        "Search hospitals...",

                        prefixIcon:
                        const Icon(
                          Icons.search_rounded,
                        ),

                        suffixIcon:
                        _searchController
                            .text
                            .isNotEmpty
                            ? IconButton(
                          onPressed: () {
                            _searchController
                                .clear();

                            _searchHospitals(
                              "",
                            );

                            setState(() {});
                          },

                          icon:
                          const Icon(
                            Icons
                                .clear_rounded,
                          ),
                        )
                            : null,

                        filled: true,

                        fillColor:
                        backgroundColor,

                        border:
                        OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(
                            14,
                          ),

                          borderSide:
                          BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 12,
                    ),

                    _buildFilters(
                      provider,
                    ),
                  ],
                ),
              ),


              // ==================================================
              // LOADING
              // ==================================================

              if (provider.isLoading)
                const LinearProgressIndicator(
                  color: primaryRed,
                  minHeight: 2,
                ),


              // ==================================================
              // ERROR
              // ==================================================

              if (provider.errorMessage != null &&
                  provider.hospitals.isEmpty)
                Expanded(
                  child: _buildErrorState(
                    provider,
                  ),
                )
              else

              // ==================================================
              // HOSPITAL LIST
              // ==================================================

                Expanded(
                  child:
                  RefreshIndicator(
                    color: primaryRed,

                    onRefresh:
                    _refresh,

                    child:
                    provider.hospitals.isEmpty
                        ? _buildEmptyState()
                        : ListView.builder(
                      padding:
                      const EdgeInsets
                          .fromLTRB(
                        16,
                        16,
                        16,
                        30,
                      ),

                      itemCount:
                      provider
                          .hospitals
                          .length,

                      itemBuilder:
                          (
                          context,
                          index,
                          ) {

                        final hospital =
                        provider
                            .hospitals[
                        index];

                        return Padding(
                          padding:
                          const EdgeInsets
                              .only(
                            bottom: 12,
                          ),

                          child:
                          _HospitalCard(
                            hospital:
                            hospital,

                            onTap: () {
                              _showHospitalDetails(
                                hospital,
                              );
                            },

                            onActiveChanged:
                                (active) {
                              provider
                                  .updateHospitalActiveStatus(
                                hospital.id,
                                active,
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }


  // ==========================================================
  // FILTERS
  // ==========================================================

  Widget _buildFilters(
      AdminHospitalProvider provider,
      ) {

    return SingleChildScrollView(
      scrollDirection:
      Axis.horizontal,

      child: Row(
        children: [

          // ----------------------------------------------------
          // HOSPITAL TYPE
          // ----------------------------------------------------

          _filterDropdown(
            label: "Type",

            value:
            provider.selectedHospitalType,

            items: const [
              "GOVERNMENT",
              "PRIVATE",
            ],

            onChanged: (value) {
              provider.setHospitalType(
                value,
              );
            },
          ),

          const SizedBox(
            width: 8,
          ),

          // ----------------------------------------------------
          // HOSPITAL STATUS
          // ----------------------------------------------------

          _filterDropdown(
            label: "Status",

            value:
            provider.selectedHospitalStatus,

            items: const [
              "ACTIVE",
              "INACTIVE",
            ],

            onChanged: (value) {
              provider.setHospitalStatus(
                value,
              );
            },
          ),

          const SizedBox(
            width: 8,
          ),

          // ----------------------------------------------------
          // VERIFICATION
          // ----------------------------------------------------

          _filterDropdown(
            label: "Verification",

            value:
            provider.selectedVerificationStatus,

            items: const [
              "PENDING",
              "VERIFIED",
              "REJECTED",
            ],

            onChanged: (value) {
              provider.setVerificationStatus(
                value,
              );
            },
          ),

          const SizedBox(
            width: 8,
          ),

          // ----------------------------------------------------
          // ACTIVE
          // ----------------------------------------------------

          _filterDropdown(
            label: "Account",

            value:
            provider.selectedActive == null
                ? null
                : provider.selectedActive!
                ? "ACTIVE"
                : "INACTIVE",

            items: const [
              "ACTIVE",
              "INACTIVE",
            ],

            onChanged: (value) {
              provider.setActive(
                value == null
                    ? null
                    : value == "ACTIVE",
              );
            },
          ),

          const SizedBox(
            width: 8,
          ),

          // ----------------------------------------------------
          // CLEAR
          // ----------------------------------------------------

          OutlinedButton.icon(
            onPressed: () {
              _searchController.clear();

              provider.clearFilters();

              setState(() {});
            },

            icon: const Icon(
              Icons.clear_all_rounded,
              size: 18,
            ),

            label: const Text(
              "Clear",
            ),

            style:
            OutlinedButton.styleFrom(
              foregroundColor:
              primaryRed,

              side:
              const BorderSide(
                color: primaryRed,
              ),

              shape:
              RoundedRectangleBorder(
                borderRadius:
                BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
    );
  }


  // ==========================================================
  // FILTER DROPDOWN
  // ==========================================================

  Widget _filterDropdown({
    required String label,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {

    return Container(
      height: 42,

      padding:
      const EdgeInsets.symmetric(
        horizontal: 10,
      ),

      decoration:
      BoxDecoration(
        color: backgroundColor,

        borderRadius:
        BorderRadius.circular(10),

        border:
        Border.all(
          color:
          Colors.grey.shade300,
        ),
      ),

      child:
      DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value:
          items.contains(value)
              ? value
              : null,

          hint: Text(
            label,

            style: TextStyle(
              fontSize: 12,
              color:
              Colors.grey.shade700,
            ),
          ),

          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 19,
          ),

          items: [
            DropdownMenuItem<String>(
              value: null,
              child: Text(
                "All $label",
                style:
                const TextStyle(
                  fontSize: 12,
                ),
              ),
            ),

            ...items.map(
                  (item) =>
                  DropdownMenuItem<String>(
                    value: item,

                    child: Text(
                      item,

                      style:
                      const TextStyle(
                        fontSize: 12,
                      ),
                    ),
                  ),
            ),
          ],

          onChanged:
          onChanged,
        ),
      ),
    );
  }


  // ==========================================================
  // ERROR STATE
  // ==========================================================

  Widget _buildErrorState(
      AdminHospitalProvider provider,
      ) {

    return Center(
      child: Padding(
        padding:
        const EdgeInsets.all(24),

        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Container(
              height: 70,
              width: 70,

              decoration:
              const BoxDecoration(
                color:
                Color(0xffFDECEC),

                shape:
                BoxShape.circle,
              ),

              child:
              const Icon(
                Icons
                    .error_outline_rounded,

                size: 40,

                color:
                primaryRed,
              ),
            ),

            const SizedBox(
              height: 18,
            ),

            const Text(
              "Unable to load hospitals",

              style: TextStyle(
                fontSize: 18,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 8,
            ),

            Text(
              provider.errorMessage ??
                  "Something went wrong.",

              textAlign:
              TextAlign.center,

              style: TextStyle(
                color:
                Colors.grey.shade600,

                fontSize: 13,
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            ElevatedButton.icon(
              onPressed:
              provider.loadHospitals,

              icon: const Icon(
                Icons.refresh_rounded,
              ),

              label:
              const Text("Retry"),

              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                primaryRed,

                foregroundColor:
                Colors.white,

                elevation: 0,

                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(
                    10,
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
  // EMPTY STATE
  // ==========================================================

  Widget _buildEmptyState() {

    return ListView(
      physics:
      const AlwaysScrollableScrollPhysics(),

      children: [

        SizedBox(
          height:
          MediaQuery.of(context).size.height *
              0.25,
        ),

        Icon(
          Icons.local_hospital_outlined,

          size: 70,

          color:
          Colors.grey.shade400,
        ),

        const SizedBox(
          height: 16,
        ),

        const Center(
          child: Text(
            "No hospitals found",

            style: TextStyle(
              fontSize: 17,
              fontWeight:
              FontWeight.bold,
            ),
          ),
        ),

        const SizedBox(
          height: 6,
        ),

        Center(
          child: Text(
            "Try changing your search or filters.",

            style: TextStyle(
              color:
              Colors.grey.shade600,

              fontSize: 13,
            ),
          ),
        ),
      ],
    );
  }


  // ==========================================================
  // HOSPITAL DETAILS
  // ==========================================================

  void _showHospitalDetails(
      AdminHospitalModel hospital,
      ) {

    showModalBottomSheet(
      context: context,

      isScrollControlled: true,

      backgroundColor:
      Colors.transparent,

      builder: (_) {
        return _HospitalDetailsSheet(
          hospital: hospital,
        );
      },
    );
  }
}


// ==========================================================
// HOSPITAL CARD
// ==========================================================

class _HospitalCard
    extends StatelessWidget {

  final AdminHospitalModel hospital;

  final VoidCallback onTap;

  final ValueChanged<bool> onActiveChanged;


  const _HospitalCard({
    required this.hospital,
    required this.onTap,
    required this.onActiveChanged,
  });


  static const Color primaryRed =
  Color(0xffC62828);


  @override
  Widget build(BuildContext context) {

    final bool isActive =
        hospital.active ?? false;

    return Card(
      elevation: 0,

      margin:
      EdgeInsets.zero,

      color:
      Colors.white,

      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(18),

        side:
        BorderSide(
          color:
          Colors.grey.shade200,
        ),
      ),

      child: InkWell(
        onTap: onTap,

        borderRadius:
        BorderRadius.circular(18),

        child: Padding(
          padding:
          const EdgeInsets.all(16),

          child: Column(
            children: [

              // ==================================================
              // HEADER
              // ==================================================

              Row(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  Container(
                    height: 52,
                    width: 52,

                    decoration:
                    BoxDecoration(
                      color:
                      const Color(
                        0xffFDECEC,
                      ),

                      borderRadius:
                      BorderRadius.circular(
                        14,
                      ),
                    ),

                    child:
                    const Icon(
                      Icons
                          .local_hospital_rounded,

                      color:
                      primaryRed,

                      size: 27,
                    ),
                  ),

                  const SizedBox(
                    width: 12,
                  ),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [

                        Text(
                          hospital.hospitalName ??
                              "Unnamed Hospital",

                          maxLines: 2,

                          overflow:
                          TextOverflow.ellipsis,

                          style:
                          const TextStyle(
                            fontSize: 16,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        const SizedBox(
                          height: 5,
                        ),

                        Text(
                          hospital.hospitalType ??
                              "Hospital",

                          style:
                          TextStyle(
                            fontSize: 12,
                            color:
                            Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Switch(
                    value: isActive,

                    activeColor:
                    primaryRed,

                    onChanged:
                    onActiveChanged,
                  ),
                ],
              ),

              const SizedBox(
                height: 14,
              ),

              // ==================================================
              // LOCATION
              // ==================================================

              _infoRow(
                Icons.location_on_outlined,

                [
                  hospital.city,
                  hospital.district,
                  hospital.state,
                ]
                    .where(
                      (item) =>
                  item != null &&
                      item!.isNotEmpty,
                )
                    .join(", "),
              ),

              const SizedBox(
                height: 8,
              ),

              // ==================================================
              // PHONE
              // ==================================================

              if (hospital.phoneNumber != null)
                _infoRow(
                  Icons.phone_outlined,
                  hospital.phoneNumber!,
                ),

              const SizedBox(
                height: 12,
              ),

              // ==================================================
              // STATUS BADGES
              // ==================================================

              Row(
                children: [

                  _statusBadge(
                    hospital.verificationStatus ??
                        "UNKNOWN",

                    _verificationColor(
                      hospital.verificationStatus,
                    ),
                  ),

                  const SizedBox(
                    width: 8,
                  ),

                  _statusBadge(
                    isActive
                        ? "ACTIVE"
                        : "INACTIVE",

                    isActive
                        ? const Color(0xff2E7D32)
                        : Colors.grey,
                  ),

                  const Spacer(),

                  const Icon(
                    Icons
                        .arrow_forward_ios_rounded,

                    size: 15,

                    color:
                    Colors.grey,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }


  // ==========================================================
  // INFO ROW
  // ==========================================================

  Widget _infoRow(
      IconData icon,
      String text,
      ) {

    if (text.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    return Row(
      children: [

        Icon(
          icon,

          size: 17,

          color:
          Colors.grey.shade600,
        ),

        const SizedBox(
          width: 8,
        ),

        Expanded(
          child: Text(
            text,

            maxLines: 1,

            overflow:
            TextOverflow.ellipsis,

            style:
            TextStyle(
              fontSize: 12,
              color:
              Colors.grey.shade700,
            ),
          ),
        ),
      ],
    );
  }


  // ==========================================================
  // STATUS BADGE
  // ==========================================================

  Widget _statusBadge(
      String text,
      Color color,
      ) {

    return Container(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),

      decoration:
      BoxDecoration(
        color:
        color.withOpacity(0.10),

        borderRadius:
        BorderRadius.circular(8),
      ),

      child: Text(
        text,

        style:
        TextStyle(
          fontSize: 9.5,
          fontWeight:
          FontWeight.bold,
          color:
          color,
        ),
      ),
    );
  }


  Color _verificationColor(
      String? status,
      ) {

    switch (status) {

      case "VERIFIED":
        return const Color(0xff2E7D32);

      case "REJECTED":
        return const Color(0xffC62828);

      case "PENDING":
        return const Color(0xffEF6C00);

      default:
        return Colors.grey;
    }
  }
}


// ==========================================================
// HOSPITAL DETAILS SHEET
// ==========================================================

class _HospitalDetailsSheet
    extends StatelessWidget {

  final AdminHospitalModel hospital;


  const _HospitalDetailsSheet({
    required this.hospital,
  });


  static const Color primaryRed =
  Color(0xffC62828);


  @override
  Widget build(BuildContext context) {

    return Container(
      height:
      MediaQuery.of(context).size.height *
          0.88,

      decoration:
      const BoxDecoration(
        color: Colors.white,

        borderRadius:
        BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),

      child: Column(
        children: [

          // ====================================================
          // HANDLE
          // ====================================================

          const SizedBox(
            height: 10,
          ),

          Container(
            height: 4,
            width: 42,

            decoration:
            BoxDecoration(
              color:
              Colors.grey.shade300,

              borderRadius:
              BorderRadius.circular(10),
            ),
          ),

          // ====================================================
          // HEADER
          // ====================================================

          Padding(
            padding:
            const EdgeInsets.fromLTRB(
              20,
              18,
              12,
              12,
            ),

            child: Row(
              children: [

                Container(
                  height: 48,
                  width: 48,

                  decoration:
                  BoxDecoration(
                    color:
                    const Color(
                      0xffFDECEC,
                    ),

                    borderRadius:
                    BorderRadius.circular(
                      13,
                    ),
                  ),

                  child:
                  const Icon(
                    Icons
                        .local_hospital_rounded,

                    color:
                    primaryRed,
                  ),
                ),

                const SizedBox(
                  width: 12,
                ),

                Expanded(
                  child: Text(
                    hospital.hospitalName ??
                        "Hospital Details",

                    style:
                    const TextStyle(
                      fontSize: 19,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ),

                IconButton(
                  onPressed: () =>
                      Navigator.pop(
                        context,
                      ),

                  icon:
                  const Icon(
                    Icons.close_rounded,
                  ),
                ),
              ],
            ),
          ),

          const Divider(
            height: 1,
          ),

          // ====================================================
          // DETAILS
          // ====================================================

          Expanded(
            child: ListView(
              padding:
              const EdgeInsets.all(20),

              children: [

                _detailSection(
                  "Basic Information",
                  [
                    _detailRow(
                      "Hospital Type",
                      hospital.hospitalType,
                    ),

                    _detailRow(
                      "Registration Number",
                      hospital.registrationNumber,
                    ),

                    _detailRow(
                      "License Number",
                      hospital.licenseNumber,
                    ),
                  ],
                ),

                _detailSection(
                  "Contact Information",
                  [
                    _detailRow(
                      "Email",
                      hospital.email,
                    ),

                    _detailRow(
                      "Phone",
                      hospital.phoneNumber,
                    ),

                    _detailRow(
                      "Emergency Contact",
                      hospital.emergencyContact,
                    ),
                  ],
                ),

                _detailSection(
                  "Address",
                  [
                    _detailRow(
                      "Address",
                      hospital.address,
                    ),

                    _detailRow(
                      "District",
                      hospital.district,
                    ),

                    _detailRow(
                      "City",
                      hospital.city,
                    ),

                    _detailRow(
                      "State",
                      hospital.state,
                    ),

                    _detailRow(
                      "Pincode",
                      hospital.pincode,
                    ),
                  ],
                ),

                _detailSection(
                  "Facilities",
                  [
                    _detailBooleanRow(
                      "Blood Bank Available",
                      hospital.bloodBankAvailable,
                    ),

                    _detailBooleanRow(
                      "Emergency Available",
                      hospital.emergencyAvailable,
                    ),

                    _detailBooleanRow(
                      "Trauma Center",
                      hospital.traumaCenter,
                    ),

                    _detailBooleanRow(
                      "ICU Available",
                      hospital.icuAvailable,
                    ),

                    _detailBooleanRow(
                      "Organ Donation Center",
                      hospital.organDonationCenter,
                    ),

                    _detailBooleanRow(
                      "Accepts Emergency Requests",
                      hospital.acceptsEmergencyRequests,
                    ),

                    _detailBooleanRow(
                      "24x7 Available",
                      hospital.is24x7Available,
                    ),
                  ],
                ),

                _detailSection(
                  "Capacity",
                  [
                    _detailRow(
                      "Total Beds",
                      hospital.totalBeds
                          ?.toString(),
                    ),

                    _detailRow(
                      "ICU Beds",
                      hospital.icuBeds
                          ?.toString(),
                    ),
                  ],
                ),

                _detailSection(
                  "Statistics",
                  [
                    _detailRow(
                      "Total Blood Requests",
                      hospital.totalBloodRequests
                          ?.toString(),
                    ),

                    _detailRow(
                      "Successful Matches",
                      hospital.successfulMatches
                          ?.toString(),
                    ),

                    _detailRow(
                      "Average Response Time",
                      hospital.averageResponseTimeMinutes
                          ?.toString() ??
                          null,
                    ),

                    _detailRow(
                      "AI Priority Score",
                      hospital.aiPriorityScore
                          ?.toString() ??
                          null,
                    ),

                    _detailRow(
                      "Hospital Rating",
                      hospital.hospitalRating
                          ?.toString() ??
                          null,
                    ),
                  ],
                ),

                _detailSection(
                  "Status",
                  [
                    _detailRow(
                      "Hospital Status",
                      hospital.hospitalStatus,
                    ),

                    _detailRow(
                      "Verification Status",
                      hospital.verificationStatus,
                    ),

                    _detailBooleanRow(
                      "Active",
                      hospital.active,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


  // ==========================================================
  // DETAIL SECTION
  // ==========================================================

  Widget _detailSection(
      String title,
      List<Widget> children,
      ) {

    return Padding(
      padding:
      const EdgeInsets.only(
        bottom: 22,
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Text(
            title,

            style:
            const TextStyle(
              fontSize: 16,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(
            height: 10,
          ),

          ...children,
        ],
      ),
    );
  }


  // ==========================================================
  // DETAIL ROW
  // ==========================================================

  Widget _detailRow(
      String label,
      String? value,
      ) {

    if (value == null ||
        value.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding:
      const EdgeInsets.only(
        bottom: 9,
      ),

      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          SizedBox(
            width: 145,

            child: Text(
              label,

              style:
              TextStyle(
                fontSize: 12,
                color:
                Colors.grey.shade600,
              ),
            ),
          ),

          Expanded(
            child: Text(
              value,

              style:
              const TextStyle(
                fontSize: 12.5,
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
  // BOOLEAN DETAIL ROW
  // ==========================================================

  Widget _detailBooleanRow(
      String label,
      bool? value,
      ) {

    if (value == null) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding:
      const EdgeInsets.only(
        bottom: 9,
      ),

      child: Row(
        children: [

          Expanded(
            child: Text(
              label,

              style:
              TextStyle(
                fontSize: 12,
                color:
                Colors.grey.shade600,
              ),
            ),
          ),

          Icon(
            value
                ? Icons.check_circle_rounded
                : Icons.cancel_rounded,

            size: 18,

            color: value
                ? const Color(
              0xff2E7D32,
            )
                : Colors.grey,
          ),

          const SizedBox(
            width: 6,
          ),

          Text(
            value
                ? "Yes"
                : "No",

            style:
            TextStyle(
              fontSize: 12,
              fontWeight:
              FontWeight.w600,
              color: value
                  ? const Color(
                0xff2E7D32,
              )
                  : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}