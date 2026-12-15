import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/admin_blood_bank_model.dart';
import '../presentation/providers/admin_blood_bank_provider.dart';
import 'admin_blood_bank_inventory_screen.dart';

// ==========================================================
// ADMIN BLOOD BANK MANAGEMENT SCREEN
// ==========================================================

class AdminBloodBankManagementScreen
    extends StatelessWidget {
  const AdminBloodBankManagementScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) =>
      AdminBloodBankProvider()
        ..loadBloodBanks(),

      child:
      const _AdminBloodBankManagementView(),
    );
  }
}

// ==========================================================
// VIEW
// ==========================================================

class _AdminBloodBankManagementView
    extends StatefulWidget {
  const _AdminBloodBankManagementView();

  @override
  State<_AdminBloodBankManagementView> createState() =>
      _AdminBloodBankManagementViewState();
}

// ==========================================================
// STATE
// ==========================================================

class _AdminBloodBankManagementViewState
    extends State<_AdminBloodBankManagementView> {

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

  Future<void> _search(
      AdminBloodBankProvider provider,
      ) async {
    await provider.searchBloodBanks(
      _searchController.text,
    );
  }

  // ==========================================================
  // VIEW DETAILS
  // ==========================================================

  Future<void> _showDetails(
      AdminBloodBankProvider provider,
      AdminBloodBankModel bloodBank,
      ) async {

    await provider.getBloodBank(
      bloodBank.id,
    );

    if (!mounted) {
      return;
    }

    final selected =
        provider.selectedBloodBank;

    if (selected == null) {
      return;
    }

    showDialog(
      context: context,
      builder: (_) {
        return _BloodBankDetailsDialog(
          bloodBank: selected,
        );
      },
    );
  }

  // ==========================================================
  // OPEN BLOOD BANK INVENTORY
  // ==========================================================

  void _openInventory(
      AdminBloodBankModel bloodBank,
      ) {

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            AdminBloodBankInventoryScreen(
              bloodBank: bloodBank,
            ),
      ),
    );
  }

  // ==========================================================
  // ACTIVE STATUS
  // ==========================================================

  Future<void> _toggleActive(
      AdminBloodBankProvider provider,
      AdminBloodBankModel bloodBank,
      ) async {

    final bool newValue =
    !(bloodBank.active ?? false);

    final bool? confirmed =
    await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape:
          RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(18),
          ),
          title: Text(
            newValue
                ? 'Activate Blood Bank'
                : 'Deactivate Blood Bank',
            style: const TextStyle(
              fontWeight:
              FontWeight.bold,
            ),
          ),
          content: Text(
            newValue
                ? 'Do you want to activate this blood bank?'
                : 'Do you want to deactivate this blood bank?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  dialogContext,
                  false,
                );
              },
              child: const Text(
                'Cancel',
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(
                  dialogContext,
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
              child: const Text(
                'Confirm',
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true) {
      return;
    }

    final success =
    await provider
        .updateBloodBankActiveStatus(
      bloodBank.id,
      newValue,
    );

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(
          success
              ? newValue
              ? 'Blood bank activated successfully'
              : 'Blood bank deactivated successfully'
              : provider.errorMessage ??
              'Failed to update blood bank',
        ),
      ),
    );
  }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      backgroundColor,

      // ========================================================
      // APP BAR
      // ========================================================

      appBar: AppBar(
        backgroundColor:
        primaryRed,

        foregroundColor:
        Colors.white,

        elevation: 0,

        title: const Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            Text(
              'Blood Bank Management',
              style: TextStyle(
                fontSize: 19,
                fontWeight:
                FontWeight.bold,
              ),
            ),
            SizedBox(height: 2),
            Text(
              'Manage registered blood banks',
              style: TextStyle(
                fontSize: 11,
              ),
            ),
          ],
        ),

        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: () {
              context
                  .read<
                  AdminBloodBankProvider>()
                  .loadBloodBanks(
                page: 0,
              );
            },
            icon: const Icon(
              Icons.refresh_rounded,
            ),
          ),
          const SizedBox(width: 6),
        ],
      ),

      // ========================================================
      // BODY
      // ========================================================

      body:
      Consumer<AdminBloodBankProvider>(
        builder: (
            context,
            provider,
            child,
            ) {
          return Column(
            children: [

              // ==================================================
              // SEARCH + FILTERS
              // ==================================================

              _buildFilterSection(
                provider,
              ),

              // ==================================================
              // CONTENT
              // ==================================================

              Expanded(
                child: _buildContent(
                  provider,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // ==========================================================
  // FILTER SECTION
  // ==========================================================

  Widget _buildFilterSection(
      AdminBloodBankProvider provider,
      ) {

    return Container(
      padding:
      const EdgeInsets.fromLTRB(
        16,
        16,
        16,
        14,
      ),
      color: Colors.white,

      child: Column(
        children: [

          // ====================================================
          // SEARCH
          // ====================================================

          TextField(
            controller:
            _searchController,

            textInputAction:
            TextInputAction.search,

            onSubmitted: (_) {
              _search(provider);
            },

            decoration:
            InputDecoration(
              hintText:
              'Search blood bank...',

              prefixIcon:
              const Icon(
                Icons.search_rounded,
              ),

              suffixIcon:
              IconButton(
                onPressed: () {
                  _search(provider);
                },
                icon: const Icon(
                  Icons.arrow_forward_rounded,
                ),
              ),

              filled: true,

              fillColor:
              const Color(
                0xffF7F8FA,
              ),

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

          // ====================================================
          // FILTER ROW
          // ====================================================

          SingleChildScrollView(
            scrollDirection:
            Axis.horizontal,

            child: Row(
              children: [

                _buildTypeFilter(
                  provider,
                ),

                const SizedBox(
                  width: 8,
                ),

                _buildStatusFilter(
                  provider,
                ),

                const SizedBox(
                  width: 8,
                ),

                _buildVerificationFilter(
                  provider,
                ),

                const SizedBox(
                  width: 8,
                ),

                _buildActiveFilter(
                  provider,
                ),

                const SizedBox(
                  width: 8,
                ),

                if (provider.hasFilters)
                  OutlinedButton.icon(
                    onPressed: () {
                      _searchController
                          .clear();

                      provider
                          .clearFilters();
                    },

                    icon: const Icon(
                      Icons.clear_rounded,
                      size: 17,
                    ),

                    label:
                    const Text(
                      'Clear',
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // TYPE FILTER
  // ==========================================================

  Widget _buildTypeFilter(
      AdminBloodBankProvider provider,
      ) {

    return _FilterDropdown(
      label: 'Type',

      value:
      provider.selectedBloodBankType,

      items: const [
        'GOVERNMENT',
        'PRIVATE',
        'RED_CROSS',
        'HOSPITAL',
      ],

      onChanged: (value) {
        provider.setBloodBankType(
          value,
        );
      },
    );
  }

  // ==========================================================
  // STATUS FILTER
  // ==========================================================

  Widget _buildStatusFilter(
      AdminBloodBankProvider provider,
      ) {

    return _FilterDropdown(
      label: 'Status',

      value:
      provider.selectedBloodBankStatus,

      items: const [
        'ACTIVE',
        'INACTIVE',
        'SUSPENDED',
      ],

      onChanged: (value) {
        provider.setBloodBankStatus(
          value,
        );
      },
    );
  }

  // ==========================================================
  // VERIFICATION FILTER
  // ==========================================================

  Widget _buildVerificationFilter(
      AdminBloodBankProvider provider,
      ) {

    return _FilterDropdown(
      label: 'Verification',

      value:
      provider.selectedVerificationStatus,

      items: const [
        'PENDING',
        'VERIFIED',
        'REJECTED',
      ],

      onChanged: (value) {
        provider
            .setVerificationStatus(
          value,
        );
      },
    );
  }

  // ==========================================================
  // ACTIVE FILTER
  // ==========================================================

  Widget _buildActiveFilter(
      AdminBloodBankProvider provider,
      ) {

    return _FilterDropdown(
      label: 'Active',

      value:
      provider.selectedActive ==
          null
          ? null
          : provider.selectedActive!
          ? 'true'
          : 'false',

      items: const [
        'true',
        'false',
      ],

      displayItems: const [
        'Active',
        'Inactive',
      ],

      onChanged: (value) {
        provider.setActive(
          value == null
              ? null
              : value == 'true',
        );
      },
    );
  }

  // ==========================================================
  // CONTENT
  // ==========================================================

  Widget _buildContent(
      AdminBloodBankProvider provider,
      ) {

    // --------------------------------------------------------
    // INITIAL LOADING
    // --------------------------------------------------------

    if (provider.isLoading &&
        provider.bloodBanks.isEmpty) {

      return const Center(
        child:
        CircularProgressIndicator(
          color: primaryRed,
        ),
      );
    }

    // --------------------------------------------------------
    // ERROR
    // --------------------------------------------------------

    if (provider.errorMessage != null &&
        provider.bloodBanks.isEmpty) {

      return _buildErrorState(
        provider,
      );
    }

    // --------------------------------------------------------
    // EMPTY
    // --------------------------------------------------------

    if (provider.bloodBanks.isEmpty) {
      return _buildEmptyState();
    }

    // --------------------------------------------------------
    // LIST
    // --------------------------------------------------------

    return Column(
      children: [

        Expanded(
          child:
          RefreshIndicator(
            color: primaryRed,

            onRefresh: () {
              return provider
                  .loadBloodBanks(
                page:
                provider.currentPage,
              );
            },

            child:
            ListView.builder(
              padding:
              const EdgeInsets.fromLTRB(
                16,
                16,
                16,
                20,
              ),

              itemCount:
              provider.bloodBanks.length,

              itemBuilder:
                  (context, index) {

                final bloodBank =
                provider.bloodBanks[
                index];

                return Padding(
                  padding:
                  const EdgeInsets.only(
                    bottom: 12,
                  ),

                  child:
                  _BloodBankCard(
                    bloodBank:
                    bloodBank,

                    // EXISTING VIEW API
                    onView: () {
                      _showDetails(
                        provider,
                        bloodBank,
                      );
                    },

                    // EXISTING ACTIVATE /
                    // DEACTIVATE API
                    onToggleActive: () {
                      _toggleActive(
                        provider,
                        bloodBank,
                      );
                    },

                    // NEW INVENTORY ACTION
                    onInventory: () {
                      _openInventory(
                        bloodBank,
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ),

        // ======================================================
        // PAGINATION
        // ======================================================

        _buildPagination(
          provider,
        ),
      ],
    );
  }

  // ==========================================================
  // ERROR STATE
  // ==========================================================

  Widget _buildErrorState(
      AdminBloodBankProvider provider,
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

              child: const Icon(
                Icons.error_outline_rounded,
                size: 40,
                color: primaryRed,
              ),
            ),

            const SizedBox(
              height: 16,
            ),

            const Text(
              'Unable to load blood banks',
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
                  'Something went wrong',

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
                provider
                    .loadBloodBanks();
              },

              icon: const Icon(
                Icons.refresh_rounded,
              ),

              label:
              const Text('Retry'),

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
  // EMPTY STATE
  // ==========================================================

  Widget _buildEmptyState() {

    return Center(
      child: Column(
        mainAxisAlignment:
        MainAxisAlignment.center,

        children: [

          Container(
            height: 80,
            width: 80,

            decoration:
            const BoxDecoration(
              color:
              Color(0xffFDECEC),
              shape:
              BoxShape.circle,
            ),

            child: const Icon(
              Icons.bloodtype_rounded,
              size: 42,
              color: primaryRed,
            ),
          ),

          const SizedBox(
            height: 18,
          ),

          const Text(
            'No blood banks found',
            style: TextStyle(
              fontSize: 18,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(
            height: 6,
          ),

          Text(
            'Try changing your search or filters.',
            style: TextStyle(
              color:
              Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // PAGINATION
  // ==========================================================

  Widget _buildPagination(
      AdminBloodBankProvider provider,
      ) {

    return Container(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 10,
      ),

      decoration:
      const BoxDecoration(
        color: Colors.white,

        boxShadow: [
          BoxShadow(
            blurRadius: 8,
            offset: Offset(0, -2),
            color:
            Color(0x12000000),
          ),
        ],
      ),

      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.center,

        children: [

          IconButton(
            onPressed:
            provider.hasPrevious &&
                !provider.isLoading
                ? provider.previousPage
                : null,

            icon: const Icon(
              Icons.chevron_left_rounded,
            ),
          ),

          Text(
            'Page ${provider.currentPage + 1}'
                '${provider.totalPages > 0 ? ' of ${provider.totalPages}' : ''}',

            style: const TextStyle(
              fontWeight:
              FontWeight.w600,
            ),
          ),

          IconButton(
            onPressed:
            provider.hasNext &&
                !provider.isLoading
                ? provider.nextPage
                : null,

            icon: const Icon(
              Icons.chevron_right_rounded,
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================================
// BLOOD BANK CARD
// ==========================================================

class _BloodBankCard
    extends StatelessWidget {

  final AdminBloodBankModel bloodBank;

  final VoidCallback onView;

  final VoidCallback onToggleActive;

  // ==========================================================
  // NEW INVENTORY CALLBACK
  // ==========================================================

  final VoidCallback onInventory;

  const _BloodBankCard({
    required this.bloodBank,
    required this.onView,
    required this.onToggleActive,
    required this.onInventory,
  });

  @override
  Widget build(BuildContext context) {

    final bool active =
        bloodBank.active ?? false;

    return Card(
      elevation: 0,

      color: Colors.white,

      margin: EdgeInsets.zero,

      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(18),

        side: BorderSide(
          color:
          Colors.grey.shade200,
        ),
      ),

      child: Padding(
        padding:
        const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            // ==================================================
            // CLICKABLE BLOOD BANK INFORMATION
            //
            // Tapping this area opens the inventory
            // of this particular blood bank.
            // ==================================================

            InkWell(
              onTap: onInventory,

              borderRadius:
              BorderRadius.circular(
                14,
              ),

              child: Padding(
                padding:
                const EdgeInsets.only(
                  bottom: 4,
                ),

                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    // ==========================================
                    // HEADER
                    // ==========================================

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
                            BorderRadius
                                .circular(
                              14,
                            ),
                          ),

                          child:
                          const Icon(
                            Icons
                                .bloodtype_rounded,

                            color:
                            Color(
                              0xffC62828,
                            ),

                            size: 28,
                          ),
                        ),

                        const SizedBox(
                          width: 12,
                        ),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                            children: [

                              Text(
                                bloodBank
                                    .bloodBankName ??
                                    'Unnamed Blood Bank',

                                maxLines: 2,

                                overflow:
                                TextOverflow
                                    .ellipsis,

                                style:
                                const TextStyle(
                                  fontSize: 16,
                                  fontWeight:
                                  FontWeight
                                      .bold,
                                ),
                              ),

                              const SizedBox(
                                height: 4,
                              ),

                              Text(
                                bloodBank
                                    .bloodBankType ??
                                    'Type unavailable',

                                style:
                                TextStyle(
                                  fontSize: 12,
                                  color: Colors
                                      .grey
                                      .shade600,
                                ),
                              ),
                            ],
                          ),
                        ),

                        _StatusBadge(
                          text: active
                              ? 'ACTIVE'
                              : 'INACTIVE',

                          active: active,
                        ),
                      ],
                    ),

                    const SizedBox(
                      height: 14,
                    ),

                    // ==========================================
                    // LOCATION
                    // ==========================================

                    _InfoRow(
                      icon:
                      Icons
                          .location_on_outlined,

                      text: [
                        bloodBank.city,
                        bloodBank.district,
                        bloodBank.state,
                      ]
                          .where(
                            (item) =>
                        item != null &&
                            item.isNotEmpty,
                      )
                          .join(', '),
                    ),

                    const SizedBox(
                      height: 7,
                    ),

                    // ==========================================
                    // PHONE
                    // ==========================================

                    _InfoRow(
                      icon:
                      Icons.phone_outlined,

                      text:
                      bloodBank.phoneNumber ??
                          'Phone unavailable',
                    ),

                    const SizedBox(
                      height: 7,
                    ),

                    // ==========================================
                    // VERIFICATION
                    // ==========================================

                    _InfoRow(
                      icon:
                      Icons
                          .verified_outlined,

                      text:
                      'Verification: ${bloodBank.verificationStatus ?? 'N/A'}',
                    ),
                  ],
                ),
              ),
            ),

            // ==================================================
            // DIVIDER
            // ==================================================

            const SizedBox(
              height: 14,
            ),

            const Divider(
              height: 1,
            ),

            const SizedBox(
              height: 10,
            ),

            // ==================================================
            // BUTTONS
            //
            // These remain completely separate from the
            // inventory InkWell.
            // ==================================================

            Row(
              children: [

                // ==============================================
                // EXISTING VIEW BUTTON
                // ==============================================

                Expanded(
                  child:
                  OutlinedButton.icon(
                    onPressed: onView,

                    icon: const Icon(
                      Icons
                          .visibility_outlined,
                      size: 18,
                    ),

                    label:
                    const Text(
                      'View',
                    ),
                  ),
                ),

                const SizedBox(
                  width: 10,
                ),

                // ==============================================
                // EXISTING ACTIVATE / DEACTIVATE BUTTON
                // ==============================================

                Expanded(
                  child:
                  ElevatedButton.icon(
                    onPressed:
                    onToggleActive,

                    icon: Icon(
                      active
                          ? Icons
                          .block_rounded
                          : Icons
                          .check_circle_outline_rounded,

                      size: 18,
                    ),

                    label: Text(
                      active
                          ? 'Deactivate'
                          : 'Activate',
                    ),

                    style:
                    ElevatedButton.styleFrom(
                      backgroundColor:
                      active
                          ? Colors.orange
                          : const Color(
                        0xff2E7D32,
                      ),

                      foregroundColor:
                      Colors.white,

                      elevation: 0,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================================
// INFO ROW
// ==========================================================

class _InfoRow
    extends StatelessWidget {

  final IconData icon;
  final String text;

  const _InfoRow({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {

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
            text.isEmpty
                ? 'Not available'
                : text,

            maxLines: 2,

            overflow:
            TextOverflow.ellipsis,

            style: TextStyle(
              fontSize: 12,
              color:
              Colors.grey.shade700,
            ),
          ),
        ),
      ],
    );
  }
}

// ==========================================================
// STATUS BADGE
// ==========================================================

class _StatusBadge
    extends StatelessWidget {

  final String text;
  final bool active;

  const _StatusBadge({
    required this.text,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),

      decoration:
      BoxDecoration(
        color: active
            ? const Color(
          0xffE8F5E9,
        )
            : const Color(
          0xffFDECEC,
        ),

        borderRadius:
        BorderRadius.circular(8),
      ),

      child: Text(
        text,

        style: TextStyle(
          fontSize: 10,

          fontWeight:
          FontWeight.bold,

          color: active
              ? const Color(
            0xff2E7D32,
          )
              : const Color(
            0xffC62828,
          ),
        ),
      ),
    );
  }
}

// ==========================================================
// FILTER DROPDOWN
// ==========================================================

class _FilterDropdown
    extends StatelessWidget {

  final String label;
  final String? value;
  final List<String> items;
  final List<String>? displayItems;
  final ValueChanged<String?> onChanged;

  const _FilterDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
    this.displayItems,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      height: 42,

      padding:
      const EdgeInsets.symmetric(
        horizontal: 10,
      ),

      decoration:
      BoxDecoration(
        color: const Color(
          0xffF7F8FA,
        ),

        borderRadius:
        BorderRadius.circular(10),

        border: Border.all(
          color:
          Colors.grey.shade200,
        ),
      ),

      child:
      DropdownButtonHideUnderline(
        child:
        DropdownButton<String>(
          value:
          items.contains(value)
              ? value
              : null,

          hint: Text(
            label,

            style:
            const TextStyle(
              fontSize: 12,
              fontWeight:
              FontWeight.w600,
            ),
          ),

          icon: const Icon(
            Icons
                .keyboard_arrow_down_rounded,
            size: 18,
          ),

          items: [

            DropdownMenuItem<String>(
              value: null,

              child: Text(
                'All $label',

                style:
                const TextStyle(
                  fontSize: 12,
                ),
              ),
            ),

            ...List.generate(
              items.length,
                  (index) {

                return DropdownMenuItem<
                    String>(
                  value:
                  items[index],

                  child: Text(
                    displayItems !=
                        null &&
                        index <
                            displayItems!
                                .length
                        ? displayItems![
                    index]
                        : items[index],

                    style:
                    const TextStyle(
                      fontSize: 12,
                    ),
                  ),
                );
              },
            ),
          ],

          onChanged:
          onChanged,
        ),
      ),
    );
  }
}

// ==========================================================
// BLOOD BANK DETAILS DIALOG
// ==========================================================

class _BloodBankDetailsDialog
    extends StatelessWidget {

  final AdminBloodBankModel bloodBank;

  const _BloodBankDetailsDialog({
    required this.bloodBank,
  });

  @override
  Widget build(BuildContext context) {

    return Dialog(
      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(20),
      ),

      child: ConstrainedBox(
        constraints:
        const BoxConstraints(
          maxWidth: 600,
          maxHeight: 700,
        ),

        child: Padding(
          padding:
          const EdgeInsets.all(20),

          child: Column(
            mainAxisSize:
            MainAxisSize.min,

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              // ==================================================
              // DIALOG HEADER
              // ==================================================

              Row(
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
                      Icons.bloodtype_rounded,
                      color:
                      Color(0xffC62828),
                    ),
                  ),

                  const SizedBox(
                    width: 12,
                  ),

                  Expanded(
                    child: Text(
                      bloodBank
                          .bloodBankName ??
                          'Blood Bank',

                      style:
                      const TextStyle(
                        fontSize: 19,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ),

                  IconButton(
                    onPressed: () {
                      Navigator.pop(
                        context,
                      );
                    },

                    icon:
                    const Icon(
                      Icons.close_rounded,
                    ),
                  ),
                ],
              ),

              const SizedBox(
                height: 16,
              ),

              // ==================================================
              // DETAILS
              // ==================================================

              Flexible(
                child:
                SingleChildScrollView(
                  child: Column(
                    children: [

                      // ==========================================
                      // BASIC INFORMATION
                      // ==========================================

                      _DetailSection(
                        title:
                        'Basic Information',

                        children: [

                          _DetailRow(
                            'Blood Bank Type',
                            bloodBank
                                .bloodBankType ??
                                'N/A',
                          ),

                          _DetailRow(
                            'Registration Number',
                            bloodBank
                                .registrationNumber ??
                                'N/A',
                          ),

                          _DetailRow(
                            'License Number',
                            bloodBank
                                .licenseNumber ??
                                'N/A',
                          ),
                        ],
                      ),

                      // ==========================================
                      // CONTACT INFORMATION
                      // ==========================================

                      _DetailSection(
                        title:
                        'Contact Information',

                        children: [

                          _DetailRow(
                            'Email',
                            bloodBank
                                .email ??
                                'N/A',
                          ),

                          _DetailRow(
                            'Phone',
                            bloodBank
                                .phoneNumber ??
                                'N/A',
                          ),

                          _DetailRow(
                            'Emergency Contact',
                            bloodBank
                                .emergencyContact ??
                                'N/A',
                          ),
                        ],
                      ),

                      // ==========================================
                      // ADDRESS
                      // ==========================================

                      _DetailSection(
                        title:
                        'Address',

                        children: [

                          _DetailRow(
                            'Address',
                            bloodBank
                                .address ??
                                'N/A',
                          ),

                          _DetailRow(
                            'District',
                            bloodBank
                                .district ??
                                'N/A',
                          ),

                          _DetailRow(
                            'City',
                            bloodBank
                                .city ??
                                'N/A',
                          ),

                          _DetailRow(
                            'State',
                            bloodBank
                                .state ??
                                'N/A',
                          ),

                          _DetailRow(
                            'Pincode',
                            bloodBank
                                .pincode ??
                                'N/A',
                          ),
                        ],
                      ),

                      // ==========================================
                      // LOCATION
                      // ==========================================

                      _DetailSection(
                        title:
                        'Location',

                        children: [

                          _DetailRow(
                            'Latitude',
                            bloodBank.latitude
                                ?.toString() ??
                                'N/A',
                          ),

                          _DetailRow(
                            'Longitude',
                            bloodBank.longitude
                                ?.toString() ??
                                'N/A',
                          ),
                        ],
                      ),

                      // ==========================================
                      // FACILITIES
                      // ==========================================

                      _DetailSection(
                        title:
                        'Facilities',

                        children: [

                          _DetailRow(
                            'Component Separation',
                            _yesNo(
                              bloodBank
                                  .componentSeparationAvailable,
                            ),
                          ),

                          _DetailRow(
                            'Emergency Service',
                            _yesNo(
                              bloodBank
                                  .emergencyServiceAvailable,
                            ),
                          ),

                          _DetailRow(
                            'Storage Facility',
                            _yesNo(
                              bloodBank
                                  .storageFacilityAvailable,
                            ),
                          ),

                          _DetailRow(
                            '24x7 Available',
                            _yesNo(
                              bloodBank
                                  .is24x7Available,
                            ),
                          ),

                          _DetailRow(
                            'Emergency Level',
                            bloodBank
                                .emergencyLevel
                                ?.toString() ??
                                'N/A',
                          ),
                        ],
                      ),

                      // ==========================================
                      // STATUS & STATISTICS
                      // ==========================================

                      _DetailSection(
                        title:
                        'Status & Statistics',

                        children: [

                          _DetailRow(
                            'Blood Bank Status',
                            bloodBank
                                .bloodBankStatus ??
                                'N/A',
                          ),

                          _DetailRow(
                            'Verification',
                            bloodBank
                                .verificationStatus ??
                                'N/A',
                          ),

                          _DetailRow(
                            'Active',
                            _yesNo(
                              bloodBank.active,
                            ),
                          ),

                          _DetailRow(
                            'AI Priority Score',
                            bloodBank
                                .aiPriorityScore
                                ?.toStringAsFixed(
                              2,
                            ) ??
                                'N/A',
                          ),

                          _DetailRow(
                            'Rating',
                            bloodBank
                                .bloodBankRating
                                ?.toStringAsFixed(
                              2,
                            ) ??
                                'N/A',
                          ),
                        ],
                      ),

                      // ==========================================
                      // ASSOCIATED HOSPITAL
                      // ==========================================

                      _DetailSection(
                        title:
                        'Associated Hospital',

                        children: [

                          _DetailRow(
                            'Hospital ID',
                            bloodBank
                                .hospitalId
                                ?.toString() ??
                                'N/A',
                          ),

                          _DetailRow(
                            'Hospital Name',
                            bloodBank
                                .hospitalName ??
                                'N/A',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================================
  // YES / NO
  // ==========================================================

  static String _yesNo(
      bool? value,
      ) {

    if (value == null) {
      return 'N/A';
    }

    return value
        ? 'Yes'
        : 'No';
  }
}

// ==========================================================
// DETAIL SECTION
// ==========================================================

class _DetailSection
    extends StatelessWidget {

  final String title;
  final List<Widget> children;

  const _DetailSection({
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      width: double.infinity,

      margin:
      const EdgeInsets.only(
        bottom: 14,
      ),

      padding:
      const EdgeInsets.all(14),

      decoration:
      BoxDecoration(
        color:
        const Color(0xffF7F8FA),

        borderRadius:
        BorderRadius.circular(14),
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Text(
            title,

            style:
            const TextStyle(
              fontWeight:
              FontWeight.bold,
              fontSize: 14,
            ),
          ),

          const SizedBox(
            height: 8,
          ),

          ...children,
        ],
      ),
    );
  }
}

// ==========================================================
// DETAIL ROW
// ==========================================================

class _DetailRow
    extends StatelessWidget {

  final String label;
  final String value;

  const _DetailRow(
      this.label,
      this.value,
      );

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding:
      const EdgeInsets.symmetric(
        vertical: 4,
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
                fontWeight:
                FontWeight.w500,
              ),
            ),
          ),

          Expanded(
            child: Text(
              value,

              style:
              const TextStyle(
                fontSize: 12,
                fontWeight:
                FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}