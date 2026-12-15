import 'package:flutter/material.dart';

import '../models/inventory_model.dart';

class InventoryCard extends StatelessWidget {
  final InventoryModel inventory;

  const InventoryCard({
    super.key,
    required this.inventory,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 18),
            _buildUnitInformation(),
            const Divider(height: 25),
            _buildDates(),
            const SizedBox(height: 14),
            _buildFlags(),
            const SizedBox(height: 12),
            _buildAdditionalInformation(),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // HEADER
  // ==========================================================

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            color: Colors.red.shade50,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            _displayText(
              inventory.bloodGroup,
              "-",
            ),
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: Colors.red.shade700,
            ),
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _displayText(
                  inventory.bloodComponent,
                  "Unknown Component",
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 3),

              Text(
                "Inventory ID: ${inventory.id}",
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(width: 8),

        _buildStatusBadge(),
      ],
    );
  }

  // ==========================================================
  // UNIT INFORMATION
  // ==========================================================

  Widget _buildUnitInformation() {
    return Row(
      children: [
        Expanded(
          child: _buildInventoryInfo(
            label: "Available",
            value: inventory.availableUnits.toString(),
            icon: Icons.check_circle_outline,
            color: Colors.green,
          ),
        ),
        Expanded(
          child: _buildInventoryInfo(
            label: "Reserved",
            value: inventory.reservedUnits.toString(),
            icon: Icons.lock_outline,
            color: Colors.orange,
          ),
        ),
        Expanded(
          child: _buildInventoryInfo(
            label: "Expired",
            value: inventory.expiredUnits.toString(),
            icon: Icons.warning_amber_outlined,
            color: Colors.red,
          ),
        ),
      ],
    );
  }

  // ==========================================================
  // INVENTORY INFORMATION ITEM
  // ==========================================================

  Widget _buildInventoryInfo({
    required String label,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Column(
      children: [
        Icon(
          icon,
          color: color,
          size: 22,
        ),

        const SizedBox(height: 5),

        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 2),

        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 11,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  // ==========================================================
  // DATES
  // ==========================================================

  Widget _buildDates() {
    return Column(
      children: [
        _buildDetailRow(
          icon: Icons.calendar_today_outlined,
          label: "Collection Date",
          value: _formatDate(
            inventory.collectionDate,
          ),
        ),

        const SizedBox(height: 9),

        _buildDetailRow(
          icon: Icons.event_busy_outlined,
          label: "Expiry Date",
          value: _formatDate(
            inventory.expiryDate,
          ),
        ),

        const SizedBox(height: 9),

        _buildDetailRow(
          icon: Icons.schedule_outlined,
          label: "Days Until Expiry",
          value: "${inventory.daysUntilExpiry} days",
        ),

        if (inventory.lastRestocked.isNotEmpty) ...[
          const SizedBox(height: 9),

          _buildDetailRow(
            icon: Icons.refresh_outlined,
            label: "Last Restocked",
            value: _formatDate(
              inventory.lastRestocked,
            ),
          ),
        ],
      ],
    );
  }

  // ==========================================================
  // FLAGS
  // ==========================================================

  Widget _buildFlags() {
    final List<Widget> flags = [];

    if (inventory.nearExpiry) {
      flags.add(
        _buildFlag(
          "Near Expiry",
          Colors.orange,
        ),
      );
    }

    if (inventory.lowStock) {
      flags.add(
        _buildFlag(
          "Low Stock",
          Colors.amber.shade800,
        ),
      );
    }

    if (inventory.criticalStock) {
      flags.add(
        _buildFlag(
          "Critical Stock",
          Colors.red,
        ),
      );
    }

    if (inventory.emergencyAvailable) {
      flags.add(
        _buildFlag(
          "Emergency Available",
          Colors.green,
        ),
      );
    }

    if (!inventory.active) {
      flags.add(
        _buildFlag(
          "Inactive",
          Colors.grey,
        ),
      );
    }

    if (flags.isEmpty) {
      return const SizedBox.shrink();
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: flags,
    );
  }

  // ==========================================================
  // ADDITIONAL INFORMATION
  // ==========================================================

  Widget _buildAdditionalInformation() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Inventory Details",
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: Colors.grey.shade800,
          ),
        ),

        const SizedBox(height: 10),

        _buildDetailRow(
          icon: Icons.inventory_2_outlined,
          label: "Minimum Units",
          value: inventory.minimumUnits.toString(),
        ),

        const SizedBox(height: 8),

        _buildDetailRow(
          icon: Icons.storage_outlined,
          label: "Storage Capacity",
          value: inventory.maximumStorageCapacity <= 0
              ? "Unlimited"
              : inventory.maximumStorageCapacity.toString(),
        ),

        const SizedBox(height: 8),

        _buildDetailRow(
          icon: Icons.add_box_outlined,
          label: "Total Collected",
          value: inventory.totalCollectedUnits.toString(),
        ),

        const SizedBox(height: 8),

        _buildDetailRow(
          icon: Icons.outbox_outlined,
          label: "Total Issued",
          value: inventory.totalIssuedUnits.toString(),
        ),

        const SizedBox(height: 8),

        _buildDetailRow(
          icon: Icons.delete_outline,
          label: "Discarded",
          value: inventory.discardedUnits.toString(),
        ),

        const SizedBox(height: 8),

        _buildDetailRow(
          icon: Icons.psychology_outlined,
          label: "Demand Score",
          value:
          "${inventory.demandPredictionScore.toStringAsFixed(1)}%",
        ),

        const SizedBox(height: 8),

        _buildDetailRow(
          icon: Icons.health_and_safety_outlined,
          label: "Health Score",
          value:
          "${inventory.inventoryHealthScore.toStringAsFixed(1)}%",
        ),

        const SizedBox(height: 12),

        Text(
          "Status: ${_displayText(
            inventory.inventoryStatus,
            inventory.active ? "ACTIVE" : "INACTIVE",
          )}",
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // ==========================================================
  // STATUS BADGE
  // ==========================================================

  Widget _buildStatusBadge() {
    final Color color = _getStatusColor();

    final String status = _displayText(
      inventory.inventoryStatus,
      inventory.active ? "ACTIVE" : "INACTIVE",
    );

    return Container(
      constraints: const BoxConstraints(
        maxWidth: 100,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  // ==========================================================
  // STATUS COLOR
  // ==========================================================

  Color _getStatusColor() {
    if (!inventory.active) {
      return Colors.grey;
    }

    if (inventory.criticalStock) {
      return Colors.red;
    }

    if (inventory.lowStock) {
      return Colors.orange;
    }

    if (inventory.nearExpiry) {
      return Colors.amber.shade800;
    }

    return Colors.green;
  }

  // ==========================================================
  // DETAIL ROW
  // ==========================================================

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(
          icon,
          size: 18,
          color: Colors.grey.shade700,
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.grey,
            ),
          ),
        ),

        const SizedBox(width: 8),

        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  // ==========================================================
  // FLAG
  // ==========================================================

  Widget _buildFlag(
      String text,
      Color color,
      ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }

  // ==========================================================
  // DATE FORMATTER
  // ==========================================================

  String _formatDate(String value) {
    if (value.trim().isEmpty) {
      return "-";
    }

    try {
      final DateTime date = DateTime.parse(value);

      return "${date.day.toString().padLeft(2, '0')}/"
          "${date.month.toString().padLeft(2, '0')}/"
          "${date.year}";
    } catch (_) {
      return value;
    }
  }

  // ==========================================================
  // DISPLAY TEXT
  // ==========================================================

  String _displayText(
      String value,
      String fallback,
      ) {
    if (value.trim().isEmpty) {
      return fallback;
    }

    return value;
  }
}