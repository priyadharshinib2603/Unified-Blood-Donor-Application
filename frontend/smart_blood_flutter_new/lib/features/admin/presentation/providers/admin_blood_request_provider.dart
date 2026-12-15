import 'package:flutter/foundation.dart';

import '../../models/admin_blood_request_model.dart';
import '../../services/admin_blood_request_api_service.dart';
class AdminBloodRequestProvider extends ChangeNotifier {
  final AdminBloodRequestApiService _apiService =
      AdminBloodRequestApiService.instance;

  // ==========================================================
  // STATE
  // ==========================================================

  List<AdminBloodRequestModel> _requests = [];

  bool _isLoading = false;
  String? _errorMessage;

  int _currentPage = 0;
  int _totalPages = 0;
  int _totalRequests = 0;

  bool _hasNext = false;
  bool _hasPrevious = false;

  // ==========================================================
  // FILTER STATE
  // ==========================================================

  DateTime? _fromDate;
  DateTime? _toDate;
  String? _selectedStatus;

  // ==========================================================
  // GETTERS
  // ==========================================================

  List<AdminBloodRequestModel> get requests => _requests;

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  int get currentPage => _currentPage;

  int get totalPages => _totalPages;

  int get totalRequests => _totalRequests;

  bool get hasNext => _hasNext;

  bool get hasPrevious => _hasPrevious;

  DateTime? get fromDate => _fromDate;

  DateTime? get toDate => _toDate;

  String? get selectedStatus => _selectedStatus;

  // ==========================================================
  // LOAD ALL REQUESTS
  // ==========================================================

  Future<void> loadRequests({
    String? search,
    String? bloodGroup,
    String? status,
    bool? active,
    int page = 0,
    int size = 10,
  }) async {
    _setLoading(true);

    try {
      _errorMessage = null;

      final response =
      await _apiService.getBloodRequests(
        search: search,
        bloodGroup: bloodGroup,
        status: status,
        active: active,
        page: page,
        size: size,
      );

      _parseResponse(response);

    } catch (e) {
      _errorMessage = e.toString();
      _requests = [];
    } finally {
      _setLoading(false);
    }
  }

  // ==========================================================
  // FILTER BY DATE + STATUS
  // ==========================================================

  Future<void> filterRequests({
    DateTime? fromDate,
    DateTime? toDate,
    String? status,
    int page = 0,
    int size = 10,
  }) async {
    _setLoading(true);

    try {
      _errorMessage = null;

      _fromDate = fromDate;
      _toDate = toDate;
      _selectedStatus = status;

      final response =
      await _apiService.filterBloodRequests(
        fromDate: _formatDate(fromDate),
        toDate: _formatDate(toDate),
        status: status,
        page: page,
        size: size,
      );

      _parseResponse(response);

    } catch (e) {
      _errorMessage = e.toString();
      _requests = [];
    } finally {
      _setLoading(false);
    }
  }

  // ==========================================================
  // NEXT PAGE
  // ==========================================================

  Future<void> nextPage({
    int size = 10,
  }) async {
    if (!_hasNext || _isLoading) {
      return;
    }

    await filterRequests(
      fromDate: _fromDate,
      toDate: _toDate,
      status: _selectedStatus,
      page: _currentPage + 1,
      size: size,
    );
  }

  // ==========================================================
  // PREVIOUS PAGE
  // ==========================================================

  Future<void> previousPage({
    int size = 10,
  }) async {
    if (!_hasPrevious || _isLoading) {
      return;
    }

    await filterRequests(
      fromDate: _fromDate,
      toDate: _toDate,
      status: _selectedStatus,
      page: _currentPage - 1,
      size: size,
    );
  }

  // ==========================================================
  // CLEAR FILTERS
  // ==========================================================

  Future<void> clearFilters({
    int size = 10,
  }) async {
    _fromDate = null;
    _toDate = null;
    _selectedStatus = null;

    await loadRequests(
      page: 0,
      size: size,
    );
  }

  // ==========================================================
  // GET SINGLE REQUEST
  // ==========================================================

  Future<AdminBloodRequestModel?> getBloodRequest(
      int requestId) async {
    try {
      final response =
      await _apiService.getBloodRequest(requestId);

      if (response is Map<String, dynamic>) {
        return AdminBloodRequestModel.fromJson(response);
      }

      return null;

    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return null;
    }
  }

  // ==========================================================
  // UPDATE REQUEST STATUS
  // ==========================================================

  Future<bool> updateRequestStatus(
      int requestId,
      String status,
      ) async {
    try {
      _errorMessage = null;

      final response =
      await _apiService.updateRequestStatus(
        requestId,
        status,
      );

      if (response is Map<String, dynamic>) {
        final updatedRequest =
        AdminBloodRequestModel.fromJson(response);

        final index = _requests.indexWhere(
              (request) => request.id == requestId,
        );

        if (index != -1) {
          _requests[index] = updatedRequest;
        }

        notifyListeners();
      }

      return true;

    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  // ==========================================================
  // UPDATE ACTIVE STATUS
  // ==========================================================

  Future<bool> updateActiveStatus(
      int requestId,
      bool active,
      ) async {
    try {
      _errorMessage = null;

      final response =
      await _apiService.updateActiveStatus(
        requestId,
        active,
      );

      if (response is Map<String, dynamic>) {
        final updatedRequest =
        AdminBloodRequestModel.fromJson(response);

        final index = _requests.indexWhere(
              (request) => request.id == requestId,
        );

        if (index != -1) {
          _requests[index] = updatedRequest;
        }

        notifyListeners();
      }

      return true;

    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  // ==========================================================
  // RESPONSE PARSER
  // ==========================================================

  void _parseResponse(dynamic response) {
    if (response is! Map<String, dynamic>) {
      throw Exception(
        'Invalid blood request response format.',
      );
    }

    final requestList =
    response['requests'];

    if (requestList is List) {
      _requests = requestList
          .whereType<Map<String, dynamic>>()
          .map(
            (json) =>
            AdminBloodRequestModel.fromJson(json),
      )
          .toList();
    } else {
      _requests = [];
    }

    _currentPage =
        response['currentPage'] ?? 0;

    _totalPages =
        response['totalPages'] ?? 0;

    _totalRequests =
        response['totalRequests'] ?? 0;

    _hasNext =
        response['hasNext'] ?? false;

    _hasPrevious =
        response['hasPrevious'] ?? false;

    notifyListeners();
  }

  // ==========================================================
  // DATE FORMATTER
  // ==========================================================

  String? _formatDate(DateTime? date) {
    if (date == null) {
      return null;
    }

    final year =
    date.year.toString().padLeft(4, '0');

    final month =
    date.month.toString().padLeft(2, '0');

    final day =
    date.day.toString().padLeft(2, '0');

    return '$year-$month-$day';
  }

  // ==========================================================
  // LOADING
  // ==========================================================

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}