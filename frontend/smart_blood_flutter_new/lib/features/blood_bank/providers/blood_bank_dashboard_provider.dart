import 'package:flutter/material.dart';

import '../../../core/storage/secure_storage_service.dart';

import '../models/inventory_model.dart';
import '../models/inventory_statistics_model.dart';

import '../services/blood_bank_api_service.dart';
import '../services/inventory_api_service.dart';

class BloodBankDashboardProvider extends ChangeNotifier {

  // ==========================================================
  // SERVICES
  // ==========================================================

  final BloodBankApiService _bloodBankApiService =
  BloodBankApiService();

  final InventoryApiService _inventoryApiService =
  InventoryApiService();

  // ==========================================================
  // LOADING STATE
  // ==========================================================

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  // ==========================================================
  // ERROR
  // ==========================================================

  String? _errorMessage;

  String? get errorMessage => _errorMessage;

  // ==========================================================
  // BLOOD BANK ID
  // ==========================================================

  int? _bloodBankId;

  int? get bloodBankId => _bloodBankId;

  // ==========================================================
  // INVENTORY
  // ==========================================================

  List<InventoryModel> _inventory = [];

  List<InventoryModel> get inventory => _inventory;

  // ==========================================================
  // INVENTORY STATISTICS
  // ==========================================================

  InventoryStatisticsModel? _statistics;

  InventoryStatisticsModel? get statistics => _statistics;

  // ==========================================================
  // LOAD DASHBOARD
  // ==========================================================

  Future<void> loadDashboard() async {
    try {
      _isLoading = true;
      _errorMessage = null;

      notifyListeners();

      // ------------------------------------------------------
      // GET JWT TOKEN
      // ------------------------------------------------------

      final token =
      await SecureStorageService.instance.getToken();

      if (token == null || token.isEmpty) {
        throw Exception(
          "Authentication token not found.",
        );
      }

      // ------------------------------------------------------
      // GET CURRENT BLOOD BANK ID
      // ------------------------------------------------------

      _bloodBankId =
      await _bloodBankApiService.getMyBloodBankId(
        token,
      );

      // ------------------------------------------------------
      // GET INVENTORY
      // ------------------------------------------------------

      _inventory =
      await _inventoryApiService.getBloodBankInventory(
        _bloodBankId!,
        token,
      );

      // ------------------------------------------------------
      // GET INVENTORY STATISTICS
      // ------------------------------------------------------

      _statistics =
      await _inventoryApiService.getInventoryStatistics(
        _bloodBankId!,
        token,
      );

      print("==========================================");
      print("      BLOOD BANK DASHBOARD LOADED");
      print("==========================================");
      print("Blood Bank ID : $_bloodBankId");

      if (_statistics != null) {
        print(
          "Total Units : "
              "${_statistics!.totalUnits}",
        );

        print(
          "Available Units : "
              "${_statistics!.availableUnits}",
        );

        print(
          "Reserved Units : "
              "${_statistics!.reservedUnits}",
        );

        print(
          "Expired Units : "
              "${_statistics!.expiredUnits}",
        );

        print(
          "Collected Units : "
              "${_statistics!.totalCollectedUnits}",
        );

        print(
          "Issued Units : "
              "${_statistics!.totalIssuedUnits}",
        );

        print(
          "Discarded Units : "
              "${_statistics!.totalDiscardedUnits}",
        );
      }

      print("==========================================");
    } catch (e) {
      _errorMessage = e.toString();

      print("==========================================");
      print(" BLOOD BANK DASHBOARD LOAD FAILED");
      print("==========================================");
      print(e);
      print("==========================================");
    } finally {
      _isLoading = false;

      notifyListeners();
    }
  }

  // ==========================================================
  // REFRESH DASHBOARD
  // ==========================================================

  Future<void> refreshDashboard() async {
    await loadDashboard();
  }

  // ==========================================================
  // CLEAR DATA
  // ==========================================================

  void clearData() {
    _bloodBankId = null;

    _inventory = [];

    _statistics = null;

    _errorMessage = null;

    notifyListeners();
  }
}