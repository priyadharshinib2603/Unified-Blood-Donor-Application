import 'package:flutter/material.dart';

import '../../../core/storage/secure_storage_service.dart';
import '../models/inventory_model.dart';
import '../services/inventory_api_service.dart';

class InventoryRecordsScreen extends StatefulWidget {
  final int bloodBankId;

  const InventoryRecordsScreen({
    super.key,
    required this.bloodBankId,
  });

  @override
  State<InventoryRecordsScreen> createState() =>
      _InventoryRecordsScreenState();
}

class _InventoryRecordsScreenState
    extends State<InventoryRecordsScreen> {

  final InventoryApiService _inventoryApiService =
  InventoryApiService();

  List<InventoryModel> _inventoryList = [];

  bool _isLoading = true;

  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadInventory();
  }

  // ==========================================================
  // LOAD INVENTORY
  // ==========================================================

  Future<void> _loadInventory() async {
    if (mounted) {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });
    }

    try {
      final token =
      await SecureStorageService.instance.getToken();

      if (token == null || token.isEmpty) {
        throw Exception(
          "Authentication token not found. Please login again.",
        );
      }

      final inventory =
      await _inventoryApiService.getInventoryByBloodBank(
        bloodBankId: widget.bloodBankId,
        token: token,
      );

      if (!mounted) return;

      setState(() {
        _inventoryList = inventory;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _errorMessage =
            _cleanErrorMessage(e);
      });
    }
  }

  String _cleanErrorMessage(Object error) {
    final message = error.toString();

    if (message.startsWith("Exception: ")) {
      return message.substring(
        "Exception: ".length,
      );
    }

    return message;
  }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xffF7F7F7),
      body: SafeArea(
        child: _buildBody(),
      ),
    );
  }

  // ==========================================================
  // BODY
  // ==========================================================

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding:
          const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment:
            MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 55,
                color: Colors.red.shade700,
              ),

              const SizedBox(height: 16),

              const Text(
                "Unable to load inventory",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                _errorMessage!,
                textAlign:
                TextAlign.center,
              ),

              const SizedBox(height: 20),

              ElevatedButton.icon(
                onPressed: _loadInventory,
                icon:
                const Icon(Icons.refresh),
                label:
                const Text("Retry"),
              ),
            ],
          ),
        ),
      );
    }

    if (_inventoryList.isEmpty) {
      return RefreshIndicator(
        onRefresh: _loadInventory,
        child: ListView(
          physics:
          const AlwaysScrollableScrollPhysics(),
          padding:
          const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 140),

            Icon(
              Icons.inventory_2_outlined,
              size: 70,
              color: Colors.grey.shade500,
            ),

            const SizedBox(height: 20),

            const Center(
              child: Text(
                "No inventory records found.",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 8),

            Center(
              child: Text(
                "Add inventory to see stock details here.",
                textAlign:
                TextAlign.center,
                style: TextStyle(
                  color:
                  Colors.grey.shade600,
                ),
              ),
            ),
          ],
        ),
      );
    }

    // ========================================================
    // TOTALS
    // ========================================================

    int totalUnits = 0;
    int availableUnits = 0;
    int reservedUnits = 0;
    int expiredUnits = 0;

    for (final inventory
    in _inventoryList) {

      totalUnits +=
          inventory.availableUnits +
              inventory.reservedUnits;

      availableUnits +=
          inventory.availableUnits;

      reservedUnits +=
          inventory.reservedUnits;

      expiredUnits +=
          inventory.expiredUnits;
    }

    // ========================================================
    // UI
    // ========================================================

    return RefreshIndicator(
      onRefresh: _loadInventory,
      child: ListView(
        physics:
        const AlwaysScrollableScrollPhysics(),
        padding:
        const EdgeInsets.all(16),
        children: [
          const Text(
            "Inventory Records",
            style: TextStyle(
              fontSize: 22,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            "Detailed blood inventory information",
            style: TextStyle(
              color:
              Colors.grey.shade600,
            ),
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: _summaryCard(
                  "Total",
                  totalUnits,
                  Icons.inventory_2_outlined,
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: _summaryCard(
                  "Available",
                  availableUnits,
                  Icons.check_circle_outline,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              Expanded(
                child: _summaryCard(
                  "Reserved",
                  reservedUnits,
                  Icons.lock_outline,
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: _summaryCard(
                  "Expired",
                  expiredUnits,
                  Icons.warning_amber_outlined,
                ),
              ),
            ],
          ),

          const SizedBox(height: 26),

          const Text(
            "Blood Group Stock",
            style: TextStyle(
              fontSize: 19,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          ..._inventoryList.map(
                (inventory) =>
                _inventoryCard(inventory),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // ==========================================================
  // SUMMARY CARD
  // ==========================================================

  Widget _summaryCard(
      String title,
      int value,
      IconData icon,
      ) {
    return Card(
      elevation: 2,
      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(16),
      ),
      child: Padding(
        padding:
        const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              color:
              Colors.red.shade700,
            ),

            const SizedBox(height: 8),

            Text(
              value.toString(),
              style:
              const TextStyle(
                fontSize: 22,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            Text(
              title,
              style: TextStyle(
                color:
                Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // INVENTORY CARD
  // ==========================================================

  Widget _inventoryCard(
      InventoryModel inventory) {

    return Card(
      margin:
      const EdgeInsets.only(
        bottom: 10,
      ),
      elevation: 1,
      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(16),
      ),
      child: Padding(
        padding:
        const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 55,
                  height: 55,
                  alignment:
                  Alignment.center,
                  decoration:
                  BoxDecoration(
                    color:
                    Colors.red.shade50,
                    borderRadius:
                    BorderRadius.circular(12),
                  ),
                  child: Text(
                    inventory.bloodGroup,
                    style: TextStyle(
                      fontWeight:
                      FontWeight.bold,
                      fontSize: 16,
                      color:
                      Colors.red.shade700,
                    ),
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        inventory.bloodGroup,
                        style:
                        const TextStyle(
                          fontSize: 17,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        inventory.bloodComponent,
                        style: TextStyle(
                          color:
                          Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),

                Text(
                  "${inventory.availableUnits} units",
                  style:
                  const TextStyle(
                    fontSize: 18,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ],
            ),

            const Divider(height: 24),

            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: [
                _unitLabel(
                  "Available",
                  inventory.availableUnits,
                ),
                _unitLabel(
                  "Reserved",
                  inventory.reservedUnits,
                ),
                _unitLabel(
                  "Expired",
                  inventory.expiredUnits,
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: [
                _statusChip(
                  "Minimum",
                  inventory.minimumUnits,
                ),

                _statusChip(
                  "Capacity",
                  inventory
                      .maximumStorageCapacity,
                ),

                _statusText(
                  inventory.inventoryStatus,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _unitLabel(
      String title,
      int value,
      ) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 11,
            color:
            Colors.grey.shade600,
          ),
        ),
        Text(
          value.toString(),
          style:
          const TextStyle(
            fontWeight:
            FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _statusChip(
      String title,
      int value,
      ) {
    return Container(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius:
        BorderRadius.circular(10),
      ),
      child: Text(
        "$title: $value",
        style:
        const TextStyle(
          fontSize: 11,
          fontWeight:
          FontWeight.w600,
        ),
      ),
    );
  }

  Widget _statusText(String status) {
    return Text(
      status.isEmpty
          ? "UNKNOWN"
          : status,
      style: TextStyle(
        fontSize: 11,
        fontWeight:
        FontWeight.bold,
        color:
        Colors.red.shade700,
      ),
    );
  }
}