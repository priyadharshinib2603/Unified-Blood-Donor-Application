import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../../models/admin_blood_bank_model.dart';
import '../../services/admin_blood_bank_api_service.dart';

class AdminBloodBankProvider extends ChangeNotifier {
  // ==========================================================
  // API SERVICE
  // ==========================================================

  final AdminBloodBankApiService _apiService =
      AdminBloodBankApiService.instance;

  // ==========================================================
  // DATA
  // ==========================================================

  List<AdminBloodBankModel> _bloodBanks = [];

  AdminBloodBankModel? _selectedBloodBank;

  // ==========================================================
  // LOADING
  // ==========================================================

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  bool _isUpdating = false;

  bool get isUpdating => _isUpdating;

  // ==========================================================
  // ERROR
  // ==========================================================

  String? _errorMessage;

  String? get errorMessage => _errorMessage;

  // ==========================================================
  // PAGINATION
  // ==========================================================

  int _currentPage = 0;

  int get currentPage => _currentPage;

  int _totalPages = 0;

  int get totalPages => _totalPages;

  int _totalBloodBanks = 0;

  int get totalBloodBanks => _totalBloodBanks;

  bool _hasNext = false;

  bool get hasNext => _hasNext;

  bool _hasPrevious = false;

  bool get hasPrevious => _hasPrevious;

  final int pageSize = 10;

  // ==========================================================
  // FILTERS
  // ==========================================================

  String _search = '';

  String get search => _search;

  String? _selectedBloodBankType;

  String? get selectedBloodBankType =>
      _selectedBloodBankType;

  String? _selectedBloodBankStatus;

  String? get selectedBloodBankStatus =>
      _selectedBloodBankStatus;

  String? _selectedVerificationStatus;

  String? get selectedVerificationStatus =>
      _selectedVerificationStatus;

  bool? _selectedActive;

  bool? get selectedActive =>
      _selectedActive;

  // ==========================================================
  // GETTERS
  // ==========================================================

  List<AdminBloodBankModel> get bloodBanks =>
      List.unmodifiable(_bloodBanks);

  AdminBloodBankModel? get selectedBloodBank =>
      _selectedBloodBank;

  bool get hasFilters {
    return _search.trim().isNotEmpty ||
        _selectedBloodBankType != null ||
        _selectedBloodBankStatus != null ||
        _selectedVerificationStatus != null ||
        _selectedActive != null;
  }

  // ==========================================================
  // SET LOADING
  // ==========================================================

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  // ==========================================================
  // LOAD BLOOD BANKS
  // ==========================================================

  Future<void> loadBloodBanks({
    int page = 0,
  }) async {
    _setLoading(true);

    _errorMessage = null;

    try {
      final response =
      await _apiService.getBloodBanks(
        search:
        _search.trim().isEmpty
            ? null
            : _search.trim(),
        bloodBankType:
        _selectedBloodBankType,
        bloodBankStatus:
        _selectedBloodBankStatus,
        verificationStatus:
        _selectedVerificationStatus,
        active:
        _selectedActive,
        page:
        page,
        size:
        pageSize,
      );

      if (response.statusCode >= 200 &&
          response.statusCode < 300) {
        final Map<String, dynamic> data =
        jsonDecode(response.body)
        as Map<String, dynamic>;

        final List<dynamic> list =
            data['bloodBanks'] as List<dynamic>? ??
                [];

        _bloodBanks = list
            .map(
              (item) =>
              AdminBloodBankModel.fromJson(
                item as Map<String, dynamic>,
              ),
        )
            .toList();

        _currentPage =
            (data['currentPage'] as num?)?.toInt() ??
                page;

        _totalPages =
            (data['totalPages'] as num?)?.toInt() ??
                0;

        _totalBloodBanks =
            (data['totalBloodBanks'] as num?)?.toInt() ??
                0;

        _hasNext =
            data['hasNext'] as bool? ?? false;

        _hasPrevious =
            data['hasPrevious'] as bool? ?? false;
      } else {
        _errorMessage =
        'Failed to load blood banks '
            '(Status: ${response.statusCode})';
      }
    } catch (e) {
      _errorMessage =
      'Unable to load blood banks: $e';
    } finally {
      _setLoading(false);
    }
  }

  // ==========================================================
  // SEARCH BLOOD BANKS
  // ==========================================================

  Future<void> searchBloodBanks(
      String value,
      ) async {
    _search = value;

    await loadBloodBanks(
      page: 0,
    );
  }

  // ==========================================================
  // SET BLOOD BANK TYPE
  // ==========================================================

  Future<void> setBloodBankType(
      String? value,
      ) async {
    _selectedBloodBankType = value;

    await loadBloodBanks(
      page: 0,
    );
  }

  // ==========================================================
  // SET BLOOD BANK STATUS
  // ==========================================================

  Future<void> setBloodBankStatus(
      String? value,
      ) async {
    _selectedBloodBankStatus = value;

    await loadBloodBanks(
      page: 0,
    );
  }

  // ==========================================================
  // SET VERIFICATION STATUS
  // ==========================================================

  Future<void> setVerificationStatus(
      String? value,
      ) async {
    _selectedVerificationStatus = value;

    await loadBloodBanks(
      page: 0,
    );
  }

  // ==========================================================
  // SET ACTIVE FILTER
  // ==========================================================

  Future<void> setActive(
      bool? value,
      ) async {
    _selectedActive = value;

    await loadBloodBanks(
      page: 0,
    );
  }

  // ==========================================================
  // CLEAR FILTERS
  // ==========================================================

  Future<void> clearFilters() async {
    _search = '';

    _selectedBloodBankType = null;

    _selectedBloodBankStatus = null;

    _selectedVerificationStatus = null;

    _selectedActive = null;

    await loadBloodBanks(
      page: 0,
    );
  }

  // ==========================================================
  // NEXT PAGE
  // ==========================================================

  Future<void> nextPage() async {
    if (!_hasNext || _isLoading) {
      return;
    }

    await loadBloodBanks(
      page: _currentPage + 1,
    );
  }

  // ==========================================================
  // PREVIOUS PAGE
  // ==========================================================

  Future<void> previousPage() async {
    if (!_hasPrevious || _isLoading) {
      return;
    }

    await loadBloodBanks(
      page: _currentPage - 1,
    );
  }

  // ==========================================================
  // GET SINGLE BLOOD BANK
  // ==========================================================

  Future<AdminBloodBankModel?> getBloodBank(
      int bloodBankId,
      ) async {
    _errorMessage = null;

    try {
      final response =
      await _apiService.getBloodBankById(
        bloodBankId,
      );

      if (response.statusCode >= 200 &&
          response.statusCode < 300) {
        final Map<String, dynamic> data =
        jsonDecode(response.body)
        as Map<String, dynamic>;

        final bloodBank =
        AdminBloodBankModel.fromJson(data);

        _selectedBloodBank = bloodBank;

        notifyListeners();

        return bloodBank;
      }

      _errorMessage =
      'Failed to load blood bank '
          '(Status: ${response.statusCode})';

      notifyListeners();

      return null;
    } catch (e) {
      _errorMessage =
      'Unable to load blood bank: $e';

      notifyListeners();

      return null;
    }
  }

  // ==========================================================
  // UPDATE BLOOD BANK
  // ==========================================================

  Future<bool> updateBloodBank(
      int bloodBankId,
      Map<String, dynamic> data,
      ) async {
    _isUpdating = true;

    _errorMessage = null;

    notifyListeners();

    try {
      final response =
      await _apiService.updateBloodBank(
        bloodBankId,
        data,
      );

      if (response.statusCode >= 200 &&
          response.statusCode < 300) {
        final Map<String, dynamic> result =
        jsonDecode(response.body)
        as Map<String, dynamic>;

        _selectedBloodBank =
            AdminBloodBankModel.fromJson(result);

        await loadBloodBanks(
          page: _currentPage,
        );

        return true;
      }

      _errorMessage =
      'Failed to update blood bank '
          '(Status: ${response.statusCode})';

      return false;
    } catch (e) {
      _errorMessage =
      'Unable to update blood bank: $e';

      return false;
    } finally {
      _isUpdating = false;
      notifyListeners();
    }
  }

  // ==========================================================
  // ACTIVATE / DEACTIVATE
  // ==========================================================

  Future<bool> updateBloodBankActiveStatus(
      int bloodBankId,
      bool active,
      ) async {
    _isUpdating = true;

    _errorMessage = null;

    notifyListeners();

    try {
      final response =
      await _apiService
          .updateBloodBankActiveStatus(
        bloodBankId,
        active,
      );

      if (response.statusCode >= 200 &&
          response.statusCode < 300) {
        final Map<String, dynamic> result =
        jsonDecode(response.body)
        as Map<String, dynamic>;

        _selectedBloodBank =
            AdminBloodBankModel.fromJson(result);

        await loadBloodBanks(
          page: _currentPage,
        );

        return true;
      }

      _errorMessage =
      'Failed to update active status '
          '(Status: ${response.statusCode})';

      return false;
    } catch (e) {
      _errorMessage =
      'Unable to update active status: $e';

      return false;
    } finally {
      _isUpdating = false;
      notifyListeners();
    }
  }

  // ==========================================================
  // CLEAR SELECTED BLOOD BANK
  // ==========================================================

  void clearSelectedBloodBank() {
    _selectedBloodBank = null;
    notifyListeners();
  }
}