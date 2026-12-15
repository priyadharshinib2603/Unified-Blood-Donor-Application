import 'package:flutter/material.dart';

import '../../../core/storage/secure_storage_service.dart';

import '../models/inventory_model.dart';
import '../models/inventory_statistics_model.dart';

import '../services/inventory_api_service.dart';
import '../services/blood_bank_api_service.dart';

import '../widgets/inventory_card.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({
    super.key,
  });

  @override
  State<InventoryScreen> createState() =>
      _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {

  // ==========================================================
  // SERVICES
  // ==========================================================

  final InventoryApiService _inventoryApiService =
  InventoryApiService();

  final BloodBankApiService _bloodBankApiService =
  BloodBankApiService();


  // ==========================================================
  // DATA
  // ==========================================================

  List<InventoryModel> inventory = [];

  InventoryStatisticsModel? statistics;

  int? bloodBankId;

  bool isLoading = true;

  String? errorMessage;


  // ==========================================================
  // INIT
  // ==========================================================

  @override
  void initState() {
    super.initState();

    loadInventory();
  }


  // ==========================================================
  // LOAD INVENTORY
  // ==========================================================

  Future<void> loadInventory() async {

    if (mounted) {
      setState(() {
        isLoading = true;
        errorMessage = null;
      });
    }

    try {

      // ------------------------------------------------------
      // GET AUTHENTICATION TOKEN
      // ------------------------------------------------------

      final String? token =
      await SecureStorageService.instance.getToken();

      if (token == null || token.isEmpty) {
        throw Exception(
          "Authentication token not found. Please login again.",
        );
      }


      // ------------------------------------------------------
      // GET LOGGED-IN BLOOD BANK ID
      // ------------------------------------------------------

      final int id =
      await _bloodBankApiService.getMyBloodBankId(
        token,
      );


      // ------------------------------------------------------
      // GET BLOOD BANK INVENTORY
      // ------------------------------------------------------

      final List<InventoryModel> inventoryData =
      await _inventoryApiService.getBloodBankInventory(
        id,
        token,
      );


      // ------------------------------------------------------
      // GET INVENTORY STATISTICS
      // ------------------------------------------------------

      final InventoryStatisticsModel statisticsData =
      await _inventoryApiService.getInventoryStatistics(
        id,
        token,
      );


      // ------------------------------------------------------
      // UPDATE UI
      // ------------------------------------------------------

      if (!mounted) {
        return;
      }

      setState(() {
        bloodBankId = id;
        inventory = inventoryData;
        statistics = statisticsData;
        isLoading = false;
        errorMessage = null;
      });

    } catch (e) {

      if (!mounted) {
        return;
      }

      setState(() {
        isLoading = false;
        errorMessage = _cleanErrorMessage(e);
      });
    }
  }


  // ==========================================================
  // REFRESH INVENTORY
  // ==========================================================

  Future<void> refreshInventory() async {
    await loadInventory();
  }


  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Blood Inventory",
        ),
        centerTitle: true,

        actions: [
          IconButton(
            onPressed: isLoading
                ? null
                : loadInventory,
            icon: const Icon(
              Icons.refresh,
            ),
            tooltip: "Refresh",
          ),
        ],
      ),

      body: _buildBody(),
    );
  }


  // ==========================================================
  // BODY
  // ==========================================================

  Widget _buildBody() {

    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }


    if (errorMessage != null) {
      return _buildErrorState();
    }


    return RefreshIndicator(
      onRefresh: refreshInventory,
      child: _buildInventoryContent(),
    );
  }


  // ==========================================================
  // ERROR STATE
  // ==========================================================

  Widget _buildErrorState() {

    return RefreshIndicator(
      onRefresh: refreshInventory,

      child: ListView(
        physics:
        const AlwaysScrollableScrollPhysics(),

        children: [
          SizedBox(
            height:
            MediaQuery.of(context).size.height * 0.65,

            child: Center(
              child: Padding(
                padding:
                const EdgeInsets.all(24),

                child: Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: [

                    Icon(
                      Icons.error_outline,
                      size: 70,
                      color: Colors.red.shade400,
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      "Unable to Load Inventory",
                      textAlign: TextAlign.center,

                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      errorMessage ??
                          "Something went wrong.",

                      textAlign: TextAlign.center,

                      style: const TextStyle(
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 20),

                    ElevatedButton.icon(
                      onPressed: loadInventory,

                      icon: const Icon(
                        Icons.refresh,
                      ),

                      label: const Text(
                        "Retry",
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }


  // ==========================================================
  // MAIN INVENTORY CONTENT
  // ==========================================================

  Widget _buildInventoryContent() {

    return ListView(
      physics:
      const AlwaysScrollableScrollPhysics(),

      padding:
      const EdgeInsets.all(16),

      children: [

        // ----------------------------------------------------
        // HEADER
        // ----------------------------------------------------

        const Text(
          "Inventory Overview",

          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 18),


        // ----------------------------------------------------
        // STATISTICS
        // ----------------------------------------------------

        if (statistics != null)
          _buildStatisticsSection(),


        const SizedBox(height: 25),


        // ----------------------------------------------------
        // INVENTORY RECORDS
        // ----------------------------------------------------

        const Text(
          "Inventory Records",

          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),


        if (inventory.isEmpty)
          _buildEmptyState()
        else
          _buildInventoryList(),
      ],
    );
  }


  // ==========================================================
  // STATISTICS SECTION
  // ==========================================================

  Widget _buildStatisticsSection() {

    final InventoryStatisticsModel stats =
    statistics!;

    return Column(
      children: [

        // ----------------------------------------------------
        // TOTAL + AVAILABLE
        // ----------------------------------------------------

        Row(
          children: [

            Expanded(
              child: _buildStatisticsCard(
                title: "Total Units",
                value:
                stats.totalUnits.toString(),
                icon:
                Icons.inventory_2_outlined,
                iconColor:
                Colors.blue,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: _buildStatisticsCard(
                title: "Available",
                value:
                stats.availableUnits.toString(),
                icon:
                Icons.check_circle_outline,
                iconColor:
                Colors.green,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),


        // ----------------------------------------------------
        // RESERVED + EXPIRED
        // ----------------------------------------------------

        Row(
          children: [

            Expanded(
              child: _buildStatisticsCard(
                title: "Reserved",
                value:
                stats.reservedUnits.toString(),
                icon:
                Icons.lock_outline,
                iconColor:
                Colors.orange,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: _buildStatisticsCard(
                title: "Expired",
                value:
                stats.expiredUnits.toString(),
                icon:
                Icons.warning_amber_outlined,
                iconColor:
                Colors.red,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),


        // ----------------------------------------------------
        // COLLECTED + ISSUED
        // ----------------------------------------------------

        Row(
          children: [

            Expanded(
              child: _buildStatisticsCard(
                title: "Collected",
                value:
                stats.totalCollectedUnits.toString(),
                icon:
                Icons.add_box_outlined,
                iconColor:
                Colors.teal,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: _buildStatisticsCard(
                title: "Issued",
                value:
                stats.totalIssuedUnits.toString(),
                icon:
                Icons.outbox_outlined,
                iconColor:
                Colors.indigo,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),


        // ----------------------------------------------------
        // DISCARDED + RECORDS
        // ----------------------------------------------------

        Row(
          children: [

            Expanded(
              child: _buildStatisticsCard(
                title: "Discarded",
                value:
                stats.totalDiscardedUnits.toString(),
                icon:
                Icons.delete_outline,
                iconColor:
                Colors.grey,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: _buildStatisticsCard(
                title: "Records",
                value:
                stats.totalInventoryRecords.toString(),
                icon:
                Icons.list_alt_outlined,
                iconColor:
                Colors.purple,
              ),
            ),
          ],
        ),

        const SizedBox(height: 18),


        // ----------------------------------------------------
        // ALERT SUMMARY
        // ----------------------------------------------------

        _buildAlertSummary(stats),
      ],
    );
  }


  // ==========================================================
  // STATISTICS CARD
  // ==========================================================

  Widget _buildStatisticsCard({
    required String title,
    required String value,
    required IconData icon,
    required Color iconColor,
  }) {

    return Card(
      elevation: 2,

      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(14),
      ),

      child: Padding(
        padding:
        const EdgeInsets.all(16),

        child: Row(
          children: [

            Container(
              padding:
              const EdgeInsets.all(10),

              decoration:
              BoxDecoration(
                color:
                iconColor.withOpacity(0.1),

                borderRadius:
                BorderRadius.circular(10),
              ),

              child: Icon(
                icon,
                color: iconColor,
                size: 26,
              ),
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
                      fontSize: 13,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    value,

                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight:
                      FontWeight.bold,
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


  // ==========================================================
  // ALERT SUMMARY
  // ==========================================================

  Widget _buildAlertSummary(
      InventoryStatisticsModel stats) {

    return Card(
      elevation: 2,

      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(14),
      ),

      child: Padding(
        padding:
        const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            const Text(
              "Inventory Alerts",

              style: TextStyle(
                fontSize: 17,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 14),

            Row(
              children: [

                Expanded(
                  child: _buildAlertItem(
                    title: "Low Stock",
                    value:
                    stats.lowStockCount.toString(),
                    icon:
                    Icons.trending_down,
                    color:
                    Colors.orange,
                  ),
                ),

                Expanded(
                  child: _buildAlertItem(
                    title: "Critical",
                    value:
                    stats.criticalStockCount.toString(),
                    icon:
                    Icons.error_outline,
                    color:
                    Colors.red,
                  ),
                ),

                Expanded(
                  child: _buildAlertItem(
                    title: "Expiring",
                    value:
                    stats.expiringSoonCount.toString(),
                    icon:
                    Icons.schedule,
                    color:
                    Colors.amber.shade800,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }


  // ==========================================================
  // ALERT ITEM
  // ==========================================================

  Widget _buildAlertItem({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {

    return Column(
      children: [

        Icon(
          icon,
          color: color,
          size: 28,
        ),

        const SizedBox(height: 6),

        Text(
          value,

          style: TextStyle(
            fontSize: 20,
            fontWeight:
            FontWeight.bold,
            color: color,
          ),
        ),

        const SizedBox(height: 3),

        Text(
          title,

          textAlign:
          TextAlign.center,

          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }


  // ==========================================================
  // INVENTORY LIST
  // ==========================================================

  Widget _buildInventoryList() {

    return Column(
      children: inventory.map(
            (InventoryModel item) {

          return Padding(
            padding:
            const EdgeInsets.only(
              bottom: 12,
            ),

            child: InventoryCard(
              inventory: item,
            ),
          );
        },
      ).toList(),
    );
  }


  // ==========================================================
  // EMPTY STATE
  // ==========================================================

  Widget _buildEmptyState() {

    return Padding(
      padding:
      const EdgeInsets.symmetric(
        vertical: 70,
      ),

      child: Column(
        children: [

          Icon(
            Icons.inventory_2_outlined,
            size: 70,
            color:
            Colors.grey.shade400,
          ),

          const SizedBox(height: 15),

          const Text(
            "No Inventory Records",

            style: TextStyle(
              fontSize: 18,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            "No blood inventory records are available.",

            textAlign:
            TextAlign.center,

            style: TextStyle(
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }


  // ==========================================================
  // CLEAN ERROR MESSAGE
  // ==========================================================

  String _cleanErrorMessage(Object error) {

    String message =
    error.toString().trim();


    // --------------------------------------------------------
    // REMOVE "Exception: "
    // --------------------------------------------------------

    if (message.startsWith(
      "Exception: ",
    )) {
      message =
          message.substring(
            "Exception: ".length,
          );
    }


    // --------------------------------------------------------
    // REMOVE "Error: "
    // --------------------------------------------------------

    if (message.startsWith(
      "Error: ",
    )) {
      message =
          message.substring(
            "Error: ".length,
          );
    }


    if (message.isEmpty) {
      return "Something went wrong while loading inventory.";
    }


    return message;
  }
}