import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../../models/admin_blood_inventory_model.dart';
import '../../services/admin_blood_bank_api_service.dart';

class AdminBloodInventoryProvider extends ChangeNotifier {
  // ==========================================================
  // API SERVICE
  // ==========================================================

  final AdminBloodBankApiService _apiService =
      AdminBloodBankApiService.instance;

  // ==========================================================
  // DATA
  // ==========================================================

  List<AdminBloodInventoryModel> _inventory = [];

  List<AdminBloodInventoryModel> get inventory =>
      List.unmodifiable(_inventory);

  // ==========================================================
  // LOADING
  // ==========================================================

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  // ==========================================================
  // ERROR
  // ==========================================================

  String? _errorMessage;

  String? get errorMessage => _errorMessage;

  // ==========================================================
  // LOAD INVENTORY
  // ==========================================================

  Future<void> loadInventory(
      int bloodBankId,
      ) async {
    _isLoading = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final response =
      await _apiService.getBloodBankInventory(
        bloodBankId,
      );

      if (response.statusCode >= 200 &&
          response.statusCode < 300) {

        final dynamic data =
        jsonDecode(response.body);

        if (data is! List) {
          _errorMessage =
          'Invalid inventory response.';
          _inventory = [];
          return;
        }

        _inventory = data
            .map(
              (item) =>
              AdminBloodInventoryModel.fromJson(
                item as Map<String, dynamic>,
              ),
        )
            .toList();

      } else {
        _errorMessage =
        'Failed to load inventory '
            '(Status: ${response.statusCode})';

        _inventory = [];
      }

    } catch (e) {
      _errorMessage =
      'Unable to load inventory: $e';

      _inventory = [];

      debugPrint(
        'Admin Blood Inventory Error: $e',
      );
    } finally {
      _isLoading = false;

      notifyListeners();
    }
  }

  // ==========================================================
  // CLEAR INVENTORY
  // ==========================================================

  void clearInventory() {
    _inventory = [];
    _errorMessage = null;

    notifyListeners();
  }
}