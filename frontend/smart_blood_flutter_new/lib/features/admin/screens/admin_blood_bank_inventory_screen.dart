import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/admin_blood_bank_model.dart';
import '../models/admin_blood_inventory_model.dart';
import '../presentation/providers/admin_blood_inventory_provider.dart';

class AdminBloodBankInventoryScreen
    extends StatelessWidget {
  final AdminBloodBankModel bloodBank;

  const AdminBloodBankInventoryScreen({
    super.key,
    required this.bloodBank,
  });

  static const Color primaryRed =
  Color(0xffC62828);

  static const Color backgroundColor =
  Color(0xffF7F8FA);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) =>
      AdminBloodInventoryProvider()
        ..loadInventory(bloodBank.id),

      child: _AdminBloodBankInventoryView(
        bloodBank: bloodBank,
      ),
    );
  }
}

class _AdminBloodBankInventoryView
    extends StatelessWidget {
  final AdminBloodBankModel bloodBank;

  const _AdminBloodBankInventoryView({
    required this.bloodBank,
  });

  static const Color primaryRed =
  Color(0xffC62828);

  static const Color backgroundColor =
  Color(0xffF7F8FA);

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

        title: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            const Text(
              'Blood Bank Inventory',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              bloodBank.bloodBankName ??
                  'Blood Bank',
              style: const TextStyle(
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
                  AdminBloodInventoryProvider>()
                  .loadInventory(
                bloodBank.id,
              );
            },
            icon: const Icon(
              Icons.refresh_rounded,
            ),
          ),
        ],
      ),

      // ========================================================
      // BODY
      // ========================================================

      body:
      Consumer<AdminBloodInventoryProvider>(
        builder: (
            context,
            provider,
            child,
            ) {
          // ----------------------------------------------------
          // LOADING
          // ----------------------------------------------------

          if (provider.isLoading &&
              provider.inventory.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(
                color: primaryRed,
              ),
            );
          }

          // ----------------------------------------------------
          // ERROR
          // ----------------------------------------------------

          if (provider.errorMessage != null &&
              provider.inventory.isEmpty) {
            return Center(
              child: Padding(
                padding:
                const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline_rounded,
                      size: 50,
                      color: primaryRed,
                    ),

                    const SizedBox(
                      height: 16,
                    ),

                    const Text(
                      'Unable to load inventory',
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
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    ElevatedButton.icon(
                      onPressed: () {
                        provider.loadInventory(
                          bloodBank.id,
                        );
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

          // ----------------------------------------------------
          // EMPTY
          // ----------------------------------------------------

          if (provider.inventory.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment:
                MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.inventory_2_outlined,
                    size: 60,
                    color: Colors.grey,
                  ),

                  SizedBox(height: 16),

                  Text(
                    'No inventory found',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 6),

                  Text(
                    'This blood bank has no active inventory records.',
                  ),
                ],
              ),
            );
          }

          // ----------------------------------------------------
          // INVENTORY LIST
          // ----------------------------------------------------

          return RefreshIndicator(
            color: primaryRed,
            onRefresh: () {
              return provider.loadInventory(
                bloodBank.id,
              );
            },
            child: ListView.builder(
              padding:
              const EdgeInsets.all(16),
              itemCount:
              provider.inventory.length,
              itemBuilder:
                  (context, index) {
                final inventory =
                provider.inventory[index];

                return Padding(
                  padding:
                  const EdgeInsets.only(
                    bottom: 12,
                  ),
                  child:
                  _InventoryCard(
                    inventory: inventory,
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// ==========================================================
// INVENTORY CARD
// ==========================================================

class _InventoryCard
    extends StatelessWidget {
  final AdminBloodInventoryModel inventory;

  const _InventoryCard({
    required this.inventory,
  });

  @override
  Widget build(BuildContext context) {
    final available =
        inventory.availableUnits ?? 0;

    final reserved =
        inventory.reservedUnits ?? 0;

    final expired =
        inventory.expiredUnits ?? 0;

    return Card(
      elevation: 0,
      color: Colors.white,
      margin: EdgeInsets.zero,
      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(18),
        side: BorderSide(
          color: Colors.grey.shade200,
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
            // HEADER
            // ==================================================

            Row(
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
                    Icons.bloodtype_rounded,
                    color:
                    Color(0xffC62828),
                    size: 28,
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
                        inventory.bloodGroup ??
                            'N/A',
                        style:
                        const TextStyle(
                          fontSize: 18,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                        height: 4,
                      ),

                      Text(
                        inventory.bloodComponent ??
                            'Component unavailable',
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

                _InventoryStatusBadge(
                  status:
                  inventory.inventoryStatus,
                ),
              ],
            ),

            const SizedBox(
              height: 16,
            ),

            // ==================================================
            // UNITS
            // ==================================================

            Row(
              children: [
                Expanded(
                  child: _UnitBox(
                    title: 'Available',
                    value:
                    available.toString(),
                  ),
                ),

                const SizedBox(
                  width: 8,
                ),

                Expanded(
                  child: _UnitBox(
                    title: 'Reserved',
                    value:
                    reserved.toString(),
                  ),
                ),

                const SizedBox(
                  width: 8,
                ),

                Expanded(
                  child: _UnitBox(
                    title: 'Expired',
                    value:
                    expired.toString(),
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 14,
            ),

            const Divider(),

            const SizedBox(
              height: 10,
            ),

            // ==================================================
            // EXPIRY
            // ==================================================

            _InventoryInfoRow(
              icon:
              Icons.event_outlined,
              label: 'Expiry Date',
              value:
              inventory.expiryDate ??
                  'N/A',
            ),

            const SizedBox(
              height: 7,
            ),

            _InventoryInfoRow(
              icon:
              Icons.timer_outlined,
              label: 'Days Until Expiry',
              value:
              inventory.daysUntilExpiry
                  ?.toString() ??
                  'N/A',
            ),

            const SizedBox(
              height: 7,
            ),

            _InventoryInfoRow(
              icon:
              Icons.warning_amber_rounded,
              label: 'Low Stock',
              value:
              _yesNo(
                inventory.lowStock,
              ),
            ),

            const SizedBox(
              height: 7,
            ),

            _InventoryInfoRow(
              icon:
              Icons.emergency_outlined,
              label: 'Emergency',
              value:
              _yesNo(
                inventory.emergencyAvailable,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _yesNo(
      bool? value,
      ) {
    if (value == null) {
      return 'N/A';
    }

    return value ? 'Yes' : 'No';
  }
}

// ==========================================================
// UNIT BOX
// ==========================================================

class _UnitBox
    extends StatelessWidget {
  final String title;
  final String value;

  const _UnitBox({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
      const EdgeInsets.symmetric(
        vertical: 12,
        horizontal: 6,
      ),
      decoration:
      BoxDecoration(
        color:
        const Color(0xffF7F8FA),
        borderRadius:
        BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            value,
            style:
            const TextStyle(
              fontSize: 18,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(
            height: 4,
          ),

          Text(
            title,
            textAlign:
            TextAlign.center,
            style:
            TextStyle(
              fontSize: 10,
              color:
              Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================================
// INVENTORY INFO ROW
// ==========================================================

class _InventoryInfoRow
    extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InventoryInfoRow({
    required this.icon,
    required this.label,
    required this.value,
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

        Text(
          '$label: ',
          style:
          TextStyle(
            fontSize: 12,
            color:
            Colors.grey.shade600,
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
    );
  }
}

// ==========================================================
// STATUS BADGE
// ==========================================================

class _InventoryStatusBadge
    extends StatelessWidget {
  final String? status;

  const _InventoryStatusBadge({
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final String text =
        status ?? 'N/A';

    return Container(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration:
      BoxDecoration(
        color:
        const Color(0xffE8F5E9),
        borderRadius:
        BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style:
        const TextStyle(
          fontSize: 10,
          fontWeight:
          FontWeight.bold,
          color:
          Color(0xff2E7D32),
        ),
      ),
    );
  }
}