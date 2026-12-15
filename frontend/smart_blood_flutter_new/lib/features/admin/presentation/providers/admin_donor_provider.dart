import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../../models/admin_donor_model.dart';
import '../../services/admin_api_service.dart';

class AdminDonorProvider extends ChangeNotifier {
  // ==========================================================
  // API SERVICE
  // ==========================================================

  final AdminApiService _apiService =
      AdminApiService.instance;

  // ==========================================================
  // STATE
  // ==========================================================

  List<AdminDonorModel> _donors = [];

  AdminDonorModel? _selectedDonor;

  bool _isLoading = false;

  bool _isUpdating = false;

  String? _errorMessage;

  // ==========================================================
  // PAGINATION
  // ==========================================================

  int _currentPage = 0;

  int _pageSize = 10;

  int _totalDonors = 0;

  int _totalPages = 0;

  bool _hasNext = false;

  bool _hasPrevious = false;

  // ==========================================================
  // FILTER STATE
  // ==========================================================

  String? _search;

  String? _bloodGroup;

  bool? _eligible;

  bool? _available;

  bool? _active;

  // ==========================================================
  // GETTERS
  // ==========================================================

  List<AdminDonorModel> get donors =>
      List.unmodifiable(_donors);

  AdminDonorModel? get selectedDonor =>
      _selectedDonor;

  bool get isLoading =>
      _isLoading;

  bool get isUpdating =>
      _isUpdating;

  String? get errorMessage =>
      _errorMessage;

  bool get hasData =>
      _donors.isNotEmpty;

  // ==========================================================
  // PAGINATION GETTERS
  // ==========================================================

  int get currentPage =>
      _currentPage;

  int get pageSize =>
      _pageSize;

  int get totalDonors =>
      _totalDonors;

  int get totalPages =>
      _totalPages;

  bool get hasNext =>
      _hasNext;

  bool get hasPrevious =>
      _hasPrevious;

  // ==========================================================
  // FILTER GETTERS
  // ==========================================================

  String? get search =>
      _search;

  String? get bloodGroup =>
      _bloodGroup;

  bool? get eligible =>
      _eligible;

  bool? get available =>
      _available;

  bool? get active =>
      _active;

  // ==========================================================
  // LOAD DONORS
  // ==========================================================

  Future<void> loadDonors({
    String? search,
    String? bloodGroup,
    bool? eligible,
    bool? available,
    bool? active,
    int page = 0,
    int size = 10,
  }) async {
    _isLoading = true;
    _errorMessage = null;

    _search = search;
    _bloodGroup = bloodGroup;
    _eligible = eligible;
    _available = available;
    _active = active;

    _currentPage = page;
    _pageSize = size;

    notifyListeners();

    try {
      final response = await _apiService.getDonors(
        search: search,
        bloodGroup: bloodGroup,
        eligible: eligible,
        available: available,
        active: active,
        page: page,
        size: size,
      );

      if (response.statusCode >= 200 &&
          response.statusCode < 300) {
        final Map<String, dynamic> data =
        jsonDecode(response.body)
        as Map<String, dynamic>;

        // ------------------------------------------------------
        // DONORS
        // ------------------------------------------------------

        final List<dynamic> donorList =
            data['donors'] as List<dynamic>? ?? [];

        _donors = donorList
            .map(
              (json) => AdminDonorModel.fromJson(
            json as Map<String, dynamic>,
          ),
        )
            .toList();

        // ------------------------------------------------------
        // PAGINATION
        // ------------------------------------------------------

        _currentPage =
        (data['currentPage'] ?? page) as int;

        _pageSize =
        (data['pageSize'] ?? size) as int;

        _totalDonors =
        (data['totalDonors'] ?? 0) as int;

        _totalPages =
        (data['totalPages'] ?? 0) as int;

        _hasNext =
        (data['hasNext'] ?? false) as bool;

        _hasPrevious =
        (data['hasPrevious'] ?? false) as bool;
      } else {
        throw Exception(
          'Failed to load donors '
              '(Status: ${response.statusCode})',
        );
      }
    } catch (e) {
      _errorMessage =
      'Unable to load donor management data.';
    } finally {
      _isLoading = false;

      notifyListeners();
    }
  }

  // ==========================================================
  // REFRESH DONORS
  // ==========================================================

  Future<void> refreshDonors() async {
    await loadDonors(
      search: _search,
      bloodGroup: _bloodGroup,
      eligible: _eligible,
      available: _available,
      active: _active,
      page: _currentPage,
      size: _pageSize,
    );
  }

  // ==========================================================
  // NEXT PAGE
  // ==========================================================

  Future<void> nextPage() async {
    if (!_hasNext || _isLoading) {
      return;
    }

    await loadDonors(
      search: _search,
      bloodGroup: _bloodGroup,
      eligible: _eligible,
      available: _available,
      active: _active,
      page: _currentPage + 1,
      size: _pageSize,
    );
  }

  // ==========================================================
  // PREVIOUS PAGE
  // ==========================================================

  Future<void> previousPage() async {
    if (!_hasPrevious || _isLoading) {
      return;
    }

    await loadDonors(
      search: _search,
      bloodGroup: _bloodGroup,
      eligible: _eligible,
      available: _available,
      active: _active,
      page: _currentPage - 1,
      size: _pageSize,
    );
  }

  // ==========================================================
  // GET DONOR BY ID
  // ==========================================================

  Future<AdminDonorModel?> getDonorById(
      int donorId,
      ) async {
    _isUpdating = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final response =
      await _apiService.getDonorById(
        donorId,
      );

      if (response.statusCode >= 200 &&
          response.statusCode < 300) {
        final Map<String, dynamic> data =
        jsonDecode(response.body)
        as Map<String, dynamic>;

        _selectedDonor =
            AdminDonorModel.fromJson(data);

        return _selectedDonor;
      }

      throw Exception(
        'Failed to load donor '
            '(Status: ${response.statusCode})',
      );
    } catch (e) {
      _errorMessage =
      'Unable to load donor details.';

      return null;
    } finally {
      _isUpdating = false;

      notifyListeners();
    }
  }

  // ==========================================================
  // UPDATE DONOR
  // ==========================================================

  Future<bool> updateDonor(
      int donorId,
      Map<String, dynamic> data,
      ) async {
    _isUpdating = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final response =
      await _apiService.updateDonor(
        donorId,
        data,
      );

      if (response.statusCode >= 200 &&
          response.statusCode < 300) {
        final Map<String, dynamic> responseData =
        jsonDecode(response.body)
        as Map<String, dynamic>;

        _selectedDonor =
            AdminDonorModel.fromJson(
              responseData,
            );

        // Refresh current list so the updated
        // donor appears immediately.
        await loadDonors(
          search: _search,
          bloodGroup: _bloodGroup,
          eligible: _eligible,
          available: _available,
          active: _active,
          page: _currentPage,
          size: _pageSize,
        );

        return true;
      }

      throw Exception(
        'Failed to update donor '
            '(Status: ${response.statusCode})',
      );
    } catch (e) {
      _errorMessage =
      'Unable to update donor.';

      return false;
    } finally {
      _isUpdating = false;

      notifyListeners();
    }
  }

  // ==========================================================
  // UPDATE ACCOUNT STATUS
  // ==========================================================

  Future<bool> updateAccountStatus(
      int donorId,
      bool enabled,
      ) async {
    _isUpdating = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final response =
      await _apiService.updateDonorAccountStatus(
        donorId,
        enabled,
      );

      if (response.statusCode >= 200 &&
          response.statusCode < 300) {
        final Map<String, dynamic> data =
        jsonDecode(response.body)
        as Map<String, dynamic>;

        _selectedDonor =
            AdminDonorModel.fromJson(data);

        await loadDonors(
          search: _search,
          bloodGroup: _bloodGroup,
          eligible: _eligible,
          available: _available,
          active: _active,
          page: _currentPage,
          size: _pageSize,
        );

        return true;
      }

      throw Exception(
        'Failed to update account status '
            '(Status: ${response.statusCode})',
      );
    } catch (e) {
      _errorMessage =
      'Unable to update donor account status.';

      return false;
    } finally {
      _isUpdating = false;

      notifyListeners();
    }
  }

  // ==========================================================
  // UPDATE ACTIVE STATUS
  // ==========================================================

  Future<bool> updateActiveStatus(
      int donorId,
      bool active,
      ) async {
    _isUpdating = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final response =
      await _apiService.updateDonorActiveStatus(
        donorId,
        active,
      );

      if (response.statusCode >= 200 &&
          response.statusCode < 300) {
        final Map<String, dynamic> data =
        jsonDecode(response.body)
        as Map<String, dynamic>;

        _selectedDonor =
            AdminDonorModel.fromJson(data);

        await loadDonors(
          search: _search,
          bloodGroup: _bloodGroup,
          eligible: _eligible,
          available: _available,
          active: _active,
          page: _currentPage,
          size: _pageSize,
        );

        return true;
      }

      throw Exception(
        'Failed to update active status '
            '(Status: ${response.statusCode})',
      );
    } catch (e) {
      _errorMessage =
      'Unable to update donor active status.';

      return false;
    } finally {
      _isUpdating = false;

      notifyListeners();
    }
  }

  // ==========================================================
  // UPDATE AI STATUS
  // ==========================================================

  Future<bool> updateAiStatus(
      int donorId,
      bool aiEnabled,
      ) async {
    _isUpdating = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final response =
      await _apiService.updateDonorAiStatus(
        donorId,
        aiEnabled,
      );

      if (response.statusCode >= 200 &&
          response.statusCode < 300) {
        final Map<String, dynamic> data =
        jsonDecode(response.body)
        as Map<String, dynamic>;

        _selectedDonor =
            AdminDonorModel.fromJson(data);

        await loadDonors(
          search: _search,
          bloodGroup: _bloodGroup,
          eligible: _eligible,
          available: _available,
          active: _active,
          page: _currentPage,
          size: _pageSize,
        );

        return true;
      }

      throw Exception(
        'Failed to update AI status '
            '(Status: ${response.statusCode})',
      );
    } catch (e) {
      _errorMessage =
      'Unable to update donor AI status.';

      return false;
    } finally {
      _isUpdating = false;

      notifyListeners();
    }
  }

  // ==========================================================
  // CLEAR SELECTED DONOR
  // ==========================================================

  void clearSelectedDonor() {
    _selectedDonor = null;

    notifyListeners();
  }

  // ==========================================================
  // CLEAR ERROR
  // ==========================================================

  void clearError() {
    _errorMessage = null;

    notifyListeners();
  }

  // ==========================================================
  // CLEAR ALL DONOR STATE
  // ==========================================================

  void clearDonorState() {
    _donors = [];

    _selectedDonor = null;

    _errorMessage = null;

    _currentPage = 0;

    _totalDonors = 0;

    _totalPages = 0;

    _hasNext = false;

    _hasPrevious = false;

    _search = null;

    _bloodGroup = null;

    _eligible = null;

    _available = null;

    _active = null;

    notifyListeners();
  }
  // ==========================================================
// SEARCH / FILTER DONORS
// ==========================================================

  Future<void> searchDonors({
    String? search,
    String? bloodGroup,
    bool? eligible,
    bool? available,
    bool? active,
    int page = 0,
    int size = 10,
  }) async {
    _isLoading = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final response = await _apiService.getDonors(
        search: search,
        bloodGroup: bloodGroup,
        eligible: eligible,
        available: available,
        active: active,
        page: page,
        size: size,
      );

      if (response.statusCode >= 200 &&
          response.statusCode < 300) {
        final Map<String, dynamic> data =
        jsonDecode(response.body) as Map<String, dynamic>;

        // Your existing provider should process the
        // response into AdminDonorModel here.
        //
        // Keep this part consistent with the fields/
        // pagination structure used in your current model.
      } else {
        _errorMessage =
        'Unable to load donor management data.';
      }
    } catch (e) {
      _errorMessage =
      'Unable to load donor management data.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}