import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../presentation/providers/admin_donor_provider.dart';
import 'admin_donor_detail_screen.dart';

class AdminDonorManagementScreen extends StatelessWidget {
  const AdminDonorManagementScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AdminDonorProvider()..loadDonors(),

      child: const _AdminDonorManagementView(),
    );
  }
}


// ==========================================================
// ADMIN DONOR MANAGEMENT VIEW
// ==========================================================

class _AdminDonorManagementView extends StatefulWidget {
  const _AdminDonorManagementView();

  @override
  State<_AdminDonorManagementView> createState() =>
      _AdminDonorManagementViewState();
}


// ==========================================================
// STATE
// ==========================================================

class _AdminDonorManagementViewState
    extends State<_AdminDonorManagementView> {

  // ==========================================================
  // COLORS
  // ==========================================================

  static const Color primaryRed =
  Color(0xffC62828);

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
        backgroundColor: primaryRed,
        foregroundColor: Colors.white,
        elevation: 0,

        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              "Donor Management",

              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 2),

            Text(
              "Manage registered blood donors",

              style: TextStyle(
                fontSize: 11,
              ),
            ),
          ],
        ),

        actions: [
          IconButton(
            tooltip: "Refresh",

            icon: const Icon(
              Icons.refresh_rounded,
            ),

            onPressed: () {
              context
                  .read<AdminDonorProvider>()
                  .loadDonors();
            },
          ),
        ],
      ),

      // ========================================================
      // BODY
      // ========================================================

      body: Consumer<AdminDonorProvider>(
        builder: (
            context,
            provider,
            child,
            ) {

          // ====================================================
          // LOADING
          // ====================================================

          if (provider.isLoading &&
              !provider.hasData) {
            return const Center(
              child: CircularProgressIndicator(
                color: primaryRed,
              ),
            );
          }


          // ====================================================
          // ERROR
          // ====================================================

          if (provider.errorMessage != null &&
              !provider.hasData) {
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

                      child: const Icon(
                        Icons.error_outline_rounded,
                        size: 40,
                        color: primaryRed,
                      ),
                    ),

                    const SizedBox(
                      height: 18,
                    ),

                    const Text(
                      "Unable to load donors",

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
                      provider.errorMessage!,

                      textAlign:
                      TextAlign.center,

                      style: TextStyle(
                        color:
                        Colors.grey.shade600,
                      ),
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    ElevatedButton.icon(
                      onPressed: () {
                        provider.loadDonors();
                      },

                      icon: const Icon(
                        Icons.refresh_rounded,
                      ),

                      label: const Text(
                        "Retry",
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


          // ====================================================
          // CONTENT
          // ====================================================

          return RefreshIndicator(
            color: primaryRed,

            onRefresh:
            provider.loadDonors,

            child: Column(
              children: [

                // ==============================================
                // SEARCH
                // ==============================================

                Padding(
                  padding:
                  const EdgeInsets.fromLTRB(
                    16,
                    16,
                    16,
                    10,
                  ),

                  child: TextField(
                    controller:
                    _searchController,

                    textInputAction:
                    TextInputAction.search,

                    onSubmitted: (_) {
                      provider.searchDonors(
                        search:
                        _searchController.text,
                      );
                    },

                    decoration:
                    InputDecoration(
                      hintText:
                      "Search donor...",

                      prefixIcon:
                      const Icon(
                        Icons.search_rounded,
                      ),

                      suffixIcon:
                      _searchController
                          .text
                          .isNotEmpty
                          ? IconButton(
                        icon:
                        const Icon(
                          Icons.clear_rounded,
                        ),

                        onPressed: () {
                          _searchController
                              .clear();

                          setState(() {});

                          provider
                              .loadDonors();
                        },
                      )
                          : null,

                      filled: true,

                      fillColor:
                      Colors.white,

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

                    onChanged: (_) {
                      setState(() {});
                    },
                  ),
                ),


                // ==============================================
                // DONOR COUNT
                // ==============================================

                Padding(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),

                  child: Row(
                    children: [

                      const Icon(
                        Icons.people_alt_rounded,
                        size: 20,
                        color: primaryRed,
                      ),

                      const SizedBox(
                        width: 8,
                      ),

                      Text(
                        "${provider.totalDonors} Donors",

                        style:
                        const TextStyle(
                          fontSize: 15,
                          fontWeight:
                          FontWeight.w700,
                        ),
                      ),

                      const Spacer(),

                      if (provider.isLoading)
                        const SizedBox(
                          height: 18,
                          width: 18,

                          child:
                          CircularProgressIndicator(
                            strokeWidth: 2,
                            color: primaryRed,
                          ),
                        ),
                    ],
                  ),
                ),


                const SizedBox(
                  height: 6,
                ),


                // ==============================================
                // DONOR LIST
                // ==============================================

                Expanded(
                  child:
                  provider.donors.isEmpty
                      ? _buildEmptyState()

                      : ListView.builder(
                    physics:
                    const AlwaysScrollableScrollPhysics(),

                    padding:
                    const EdgeInsets.fromLTRB(
                      16,
                      8,
                      16,
                      24,
                    ),

                    itemCount:
                    provider.donors.length,

                    itemBuilder:
                        (
                        context,
                        index,
                        ) {
                      final donor =
                      provider.donors[index];

                      return _DonorCard(
                        donor: donor,
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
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

        const SizedBox(
          height: 100,
        ),

        Icon(
          Icons.people_outline_rounded,

          size: 64,

          color:
          Colors.grey.shade400,
        ),

        const SizedBox(
          height: 16,
        ),

        const Center(
          child: Text(
            "No donors found",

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
              color: Colors.grey,
              fontSize: 13,
            ),
          ),
        ),
      ],
    );
  }
}


// ==========================================================
// DONOR CARD
// ==========================================================

class _DonorCard extends StatelessWidget {

  final dynamic donor;

  const _DonorCard({
    required this.donor,
  });


  @override
  Widget build(BuildContext context) {

    return Card(
      elevation: 0,

      margin:
      const EdgeInsets.only(
        bottom: 12,
      ),

      color: Colors.white,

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

      // ======================================================
      // WHOLE CARD IS CLICKABLE
      // ======================================================

      child: InkWell(
        borderRadius:
        BorderRadius.circular(18),

        onTap: () {

          // -----------------------------------------------
          // Keep the EXISTING provider instance.
          //
          // We are NOT creating a new provider here.
          // -----------------------------------------------

          final provider =
          context.read<AdminDonorProvider>();


          // -----------------------------------------------
          // Open donor detail screen
          // -----------------------------------------------

          Navigator.push(
            context,

            MaterialPageRoute(
              builder: (_) =>
                  ChangeNotifierProvider.value(
                    value: provider,

                    child:
                    AdminDonorDetailScreen(
                      donorId: donor.id,
                    ),
                  ),
            ),
          );
        },

        child: Padding(
          padding:
          const EdgeInsets.all(16),

          child: Row(
            children: [

              // ============================================
              // BLOOD GROUP
              // ============================================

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
                    15,
                  ),
                ),

                child: Center(
                  child: Text(
                    donor.bloodGroup
                        ?.toString()
                        .split('.')
                        .last ??
                        "-",

                    textAlign:
                    TextAlign.center,

                    style:
                    const TextStyle(
                      color:
                      Color(0xffC62828),

                      fontSize: 15,

                      fontWeight:
                      FontWeight.w800,
                    ),
                  ),
                ),
              ),


              const SizedBox(
                width: 14,
              ),


              // ============================================
              // DONOR INFORMATION
              // ============================================

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    Text(
                      donor.fullName ??
                          "Unknown Donor",

                      maxLines: 1,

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
                      donor.phoneNumber ??
                          "No phone number",

                      style: TextStyle(
                        fontSize: 12,

                        color:
                        Colors.grey.shade600,
                      ),
                    ),

                    const SizedBox(
                      height: 5,
                    ),

                    Text(
                      donor.city ??
                          "Location unavailable",

                      maxLines: 1,

                      overflow:
                      TextOverflow.ellipsis,

                      style: TextStyle(
                        fontSize: 12,

                        color:
                        Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),


              // ============================================
              // STATUS
              // ============================================

              Column(
                crossAxisAlignment:
                CrossAxisAlignment.end,

                children: [

                  _StatusChip(
                    label:
                    donor.active == true
                        ? "Active"
                        : "Inactive",

                    isActive:
                    donor.active == true,
                  ),

                  const SizedBox(
                    height: 6,
                  ),

                  _StatusChip(
                    label:
                    donor.available == true
                        ? "Available"
                        : "Unavailable",

                    isActive:
                    donor.available == true,
                  ),

                  const SizedBox(
                    height: 8,
                  ),

                  // Small indication that
                  // the card can be opened.

                  Icon(
                    Icons.arrow_forward_ios_rounded,

                    size: 12,

                    color:
                    Colors.grey.shade400,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}


// ==========================================================
// STATUS CHIP
// ==========================================================

class _StatusChip extends StatelessWidget {

  final String label;

  final bool isActive;

  const _StatusChip({
    required this.label,
    required this.isActive,
  });


  @override
  Widget build(BuildContext context) {

    return Container(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 5,
      ),

      decoration:
      BoxDecoration(
        color:
        isActive
            ? const Color(
          0xffE8F5E9,
        )
            : const Color(
          0xffF5F5F5,
        ),

        borderRadius:
        BorderRadius.circular(8),
      ),

      child: Text(
        label,

        style: TextStyle(
          fontSize: 9,

          fontWeight:
          FontWeight.w700,

          color:
          isActive
              ? const Color(
            0xff2E7D32,
          )
              : Colors.grey.shade600,
        ),
      ),
    );
  }
}