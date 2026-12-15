import 'package:flutter/material.dart';

import '../../../core/storage/secure_storage_service.dart';

import '../models/inventory_model.dart';
import '../services/inventory_api_service.dart';

class EditInventoryScreen extends StatefulWidget {
  final int bloodBankId;

  const EditInventoryScreen({
    super.key,
    required this.bloodBankId,
  });

  @override
  State<EditInventoryScreen> createState() =>
      _EditInventoryScreenState();
}

class _EditInventoryScreenState
    extends State<EditInventoryScreen> {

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

  // ==========================================================
  // EDIT SELECTED INVENTORY
  // ==========================================================

  Future<void> _openEditForm(
      InventoryModel inventory) async {

    final bool? updated =
    await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            _InventoryEditForm(
              inventory: inventory,
              inventoryApiService:
              _inventoryApiService,
            ),
      ),
    );

    if (updated == true) {
      await _loadInventory();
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
                color:
                Colors.red.shade700,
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
                onPressed:
                _loadInventory,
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
              Icons.edit_note,
              size: 70,
              color:
              Colors.grey.shade500,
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
                "Add inventory records before editing them.",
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

    return RefreshIndicator(
      onRefresh: _loadInventory,
      child: ListView(
        physics:
        const AlwaysScrollableScrollPhysics(),
        padding:
        const EdgeInsets.all(16),
        children: [
          const Text(
            "Edit Inventory",
            style: TextStyle(
              fontSize: 22,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            "Select a blood inventory record to update.",
            style: TextStyle(
              color:
              Colors.grey.shade600,
            ),
          ),

          const SizedBox(height: 20),

          ..._inventoryList.map(
                (inventory) =>
                _buildInventoryCard(inventory),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // ==========================================================
  // INVENTORY CARD
  // ==========================================================

  Widget _buildInventoryCard(
      InventoryModel inventory) {

    return Card(
      margin:
      const EdgeInsets.only(
        bottom: 12,
      ),
      elevation: 2,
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
                      fontSize: 16,
                      fontWeight:
                      FontWeight.bold,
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

                IconButton(
                  tooltip:
                  "Edit Inventory",
                  icon: Icon(
                    Icons.edit,
                    color:
                    Colors.red.shade700,
                  ),
                  onPressed: () {
                    _openEditForm(
                      inventory,
                    );
                  },
                ),
              ],
            ),

            const Divider(height: 24),

            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: [
                _valueColumn(
                  "Available",
                  inventory.availableUnits,
                ),

                _valueColumn(
                  "Reserved",
                  inventory.reservedUnits,
                ),

                _valueColumn(
                  "Expired",
                  inventory.expiredUnits,
                ),

                _valueColumn(
                  "Minimum",
                  inventory.minimumUnits,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _valueColumn(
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
        const SizedBox(height: 3),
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
}

// ==========================================================
// ACTUAL EDIT FORM
// ==========================================================

class _InventoryEditForm
    extends StatefulWidget {

  final InventoryModel inventory;

  final InventoryApiService
  inventoryApiService;

  const _InventoryEditForm({
    required this.inventory,
    required this.inventoryApiService,
  });

  @override
  State<_InventoryEditForm> createState() =>
      _InventoryEditFormState();
}

class _InventoryEditFormState
    extends State<_InventoryEditForm> {

  late TextEditingController
  _availableUnitsController;

  late TextEditingController
  _reservedUnitsController;

  late TextEditingController
  _expiredUnitsController;

  late TextEditingController
  _minimumUnitsController;

  late TextEditingController
  _maximumCapacityController;

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();

    _availableUnitsController =
        TextEditingController(
          text:
          widget.inventory.availableUnits
              .toString(),
        );

    _reservedUnitsController =
        TextEditingController(
          text:
          widget.inventory.reservedUnits
              .toString(),
        );

    _expiredUnitsController =
        TextEditingController(
          text:
          widget.inventory.expiredUnits
              .toString(),
        );

    _minimumUnitsController =
        TextEditingController(
          text:
          widget.inventory.minimumUnits
              .toString(),
        );

    _maximumCapacityController =
        TextEditingController(
          text:
          widget.inventory
              .maximumStorageCapacity
              .toString(),
        );
  }

  @override
  void dispose() {
    _availableUnitsController.dispose();
    _reservedUnitsController.dispose();
    _expiredUnitsController.dispose();
    _minimumUnitsController.dispose();
    _maximumCapacityController.dispose();

    super.dispose();
  }

  // ==========================================================
  // SAVE
  // ==========================================================

  Future<void> _save() async {
    final available =
    int.tryParse(
      _availableUnitsController.text.trim(),
    );

    final reserved =
    int.tryParse(
      _reservedUnitsController.text.trim(),
    );

    final expired =
    int.tryParse(
      _expiredUnitsController.text.trim(),
    );

    final minimum =
    int.tryParse(
      _minimumUnitsController.text.trim(),
    );

    final capacity =
    int.tryParse(
      _maximumCapacityController.text.trim(),
    );

    if (available == null ||
        reserved == null ||
        expired == null ||
        minimum == null ||
        capacity == null) {
      _showMessage(
        "Please enter valid numbers.",
        Colors.red,
      );
      return;
    }

    if (available < 0 ||
        reserved < 0 ||
        expired < 0 ||
        minimum < 0 ||
        capacity < 0) {
      _showMessage(
        "Units cannot be negative.",
        Colors.red,
      );
      return;
    }

    if (available + reserved >
        capacity) {
      _showMessage(
        "Available + reserved units cannot exceed storage capacity.",
        Colors.red,
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      final token =
      await SecureStorageService.instance
          .getToken();

      if (token == null ||
          token.isEmpty) {
        throw Exception(
          "Authentication token not found. Please login again.",
        );
      }

      final data =
      <String, dynamic>{
        "bloodGroup":
        widget.inventory.bloodGroup,

        "bloodComponent":
        widget.inventory.bloodComponent,

        "availableUnits":
        available,

        "reservedUnits":
        reserved,

        "expiredUnits":
        expired,

        "minimumUnits":
        minimum,

        "maximumStorageCapacity":
        capacity,

        "collectionDate":
        widget.inventory.collectionDate,

        "expiryDate":
        widget.inventory.expiryDate,
      };

      await widget.inventoryApiService
          .updateInventory(
        id: widget.inventory.id,
        inventoryData: data,
        token: token,
      );

      if (!mounted) return;

      _showMessage(
        "Inventory updated successfully.",
        Colors.green,
      );

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      _showMessage(
        _cleanErrorMessage(e),
        Colors.red,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  String _cleanErrorMessage(Object error) {
    final message = error.toString();

    if (message.startsWith(
        "Exception: ")) {
      return message.substring(
        "Exception: ".length,
      );
    }

    return message;
  }

  void _showMessage(
      String message,
      Color color,
      ) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content:
        Text(message),
        backgroundColor:
        color,
      ),
    );
  }

  // ==========================================================
  // BUILD FORM
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
        const Text("Edit Inventory"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding:
        const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            _infoCard(
              "Blood Group",
              widget.inventory.bloodGroup,
            ),

            const SizedBox(height: 10),

            _infoCard(
              "Component",
              widget.inventory.bloodComponent,
            ),

            const SizedBox(height: 24),

            const Text(
              "Stock Details",
              style: TextStyle(
                fontSize: 20,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 14),

            _numberField(
              controller:
              _availableUnitsController,
              label:
              "Available Units",
              icon:
              Icons.check_circle_outline,
            ),

            _numberField(
              controller:
              _reservedUnitsController,
              label:
              "Reserved Units",
              icon:
              Icons.lock_outline,
            ),

            _numberField(
              controller:
              _expiredUnitsController,
              label:
              "Expired Units",
              icon:
              Icons.warning_amber_outlined,
            ),

            _numberField(
              controller:
              _minimumUnitsController,
              label:
              "Minimum Units",
              icon:
              Icons.trending_down,
            ),

            _numberField(
              controller:
              _maximumCapacityController,
              label:
              "Maximum Storage Capacity",
              icon:
              Icons.inventory_2_outlined,
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 52,
              child:
              ElevatedButton.icon(
                onPressed:
                _isSaving
                    ? null
                    : _save,
                icon:
                _isSaving
                    ? const SizedBox(
                  width: 20,
                  height: 20,
                  child:
                  CircularProgressIndicator(
                    strokeWidth: 2,
                    color:
                    Colors.white,
                  ),
                )
                    : const Icon(
                  Icons.save,
                ),
                label: Text(
                  _isSaving
                      ? "Updating..."
                      : "Update Inventory",
                ),
                style:
                ElevatedButton.styleFrom(
                  backgroundColor:
                  Colors.red.shade700,
                  foregroundColor:
                  Colors.white,
                  shape:
                  RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(
                      14,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoCard(
      String title,
      String value,
      ) {
    return Container(
      width: double.infinity,
      padding:
      const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius:
        BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style:
            const TextStyle(
              fontWeight:
              FontWeight.w600,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight:
              FontWeight.bold,
              color:
              Colors.red.shade700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _numberField({
    required TextEditingController
    controller,
    required String label,
    required IconData icon,
  }) {
    return Padding(
      padding:
      const EdgeInsets.only(
        bottom: 14,
      ),
      child: TextFormField(
        controller:
        controller,
        keyboardType:
        TextInputType.number,
        decoration:
        InputDecoration(
          labelText: label,
          prefixIcon:
          Icon(
            icon,
            color:
            Colors.red.shade700,
          ),
          border:
          OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(
              14,
            ),
          ),
          focusedBorder:
          OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(
              14,
            ),
            borderSide:
            BorderSide(
              color:
              Colors.red.shade700,
              width: 2,
            ),
          ),
        ),
      ),
    );
  }
}