import 'package:flutter/foundation.dart';

import '../../models/admin_hospital_model.dart';
import '../../services/admin_hospital_api_service.dart';

class AdminHospitalProvider extends ChangeNotifier {
  // ==========================================================
  // API SERVICE
  // ==========================================================

  final AdminHospitalApiService _apiService =
      AdminHospitalApiService.instance;

  // ==========================================================
  // STATE
  // ==========================================================

  List<AdminHospitalModel> _hospitals = [];

  AdminHospitalModel? _selectedHospital;

  bool _isLoading = false;

  bool _isLoadingDetails = false;

  bool _isUpdating = false;

  String? _errorMessage;

  // ==========================================================
  // PAGINATION
  // ==========================================================

  int _currentPage = 0;

  int _totalPages = 0;

  int _totalHospitals = 0;

  bool _hasNext = false;

  bool _hasPrevious = false;

  static const int pageSize = 10;

  // ==========================================================
  // SEARCH
  // ==========================================================

  String _searchQuery = '';

  // ==========================================================
  // FILTERS
  // ==========================================================

  String? _selectedHospitalType;

  String? _selectedHospitalStatus;

  String? _selectedVerificationStatus;

  bool? _selectedActive;

  // ==========================================================
  // GETTERS
  // ==========================================================

  List<AdminHospitalModel> get hospitals =>
      List.unmodifiable(_hospitals);

  AdminHospitalModel? get selectedHospital =>
      _selectedHospital;

  bool get isLoading =>
      _isLoading;

  bool get isLoadingDetails =>
      _isLoadingDetails;

  bool get isUpdating =>
      _isUpdating;

  String? get errorMessage =>
      _errorMessage;

  int get currentPage =>
      _currentPage;

  int get totalPages =>
      _totalPages;

  int get totalHospitals =>
      _totalHospitals;

  bool get hasNext =>
      _hasNext;

  bool get hasPrevious =>
      _hasPrevious;

  String get searchQuery =>
      _searchQuery;

  String? get selectedHospitalType =>
      _selectedHospitalType;

  String? get selectedHospitalStatus =>
      _selectedHospitalStatus;

  String? get selectedVerificationStatus =>
      _selectedVerificationStatus;

  bool? get selectedActive =>
      _selectedActive;

  // ==========================================================
  // LOAD HOSPITALS
  // ==========================================================

  Future<void> loadHospitals() async {
    _isLoading = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final response =
      await _apiService.getHospitals(
        search: _searchQuery.isEmpty
            ? null
            : _searchQuery,
        hospitalType:
        _selectedHospitalType,
        hospitalStatus:
        _selectedHospitalStatus,
        verificationStatus:
        _selectedVerificationStatus,
        active:
        _selectedActive,
        page:
        _currentPage,
        size:
        pageSize,
      );
      print('');
      print('==========================================');
      print('ADMIN HOSPITAL PROVIDER');
      print('Received hospitals: ${response.hospitals.length}');
      print('Current page: ${response.currentPage}');
      print('Total pages: ${response.totalPages}');
      print('Total hospitals: ${response.totalHospitals}');
      print('Has next: ${response.hasNext}');
      print('==========================================');
      print('');

      _hospitals = response.hospitals;
      _hospitals = response.hospitals;

      _currentPage =
          response.currentPage;

      _totalPages =
          response.totalPages;

      _totalHospitals =
          response.totalHospitals;

      _hasNext =
          response.hasNext;

      _hasPrevious =
          response.hasPrevious;
    } catch (e) {
      _errorMessage =
          e.toString();
    } finally {
      _isLoading = false;

      notifyListeners();
    }
  }

  // ==========================================================
  // SEARCH HOSPITALS
  // ==========================================================

  Future<void> searchHospitals(
      String value,
      ) async {
    _searchQuery = value.trim();

    _currentPage = 0;

    await loadHospitals();
  }

  // ==========================================================
  // SET SEARCH QUERY
  // ==========================================================

  void setSearchQuery(
      String value,
      ) {
    _searchQuery = value;

    notifyListeners();
  }

  // ==========================================================
  // HOSPITAL TYPE FILTER
  // ==========================================================

  Future<void> setHospitalType(
      String? value,
      ) async {
    _selectedHospitalType = value;

    _currentPage = 0;

    await loadHospitals();
  }

  // ==========================================================
  // HOSPITAL STATUS FILTER
  // ==========================================================

  Future<void> setHospitalStatus(
      String? value,
      ) async {
    _selectedHospitalStatus = value;

    _currentPage = 0;

    await loadHospitals();
  }

  // ==========================================================
  // VERIFICATION STATUS FILTER
  // ==========================================================

  Future<void> setVerificationStatus(
      String? value,
      ) async {
    _selectedVerificationStatus = value;

    _currentPage = 0;

    await loadHospitals();
  }

  // ==========================================================
  // ACTIVE FILTER
  // ==========================================================

  Future<void> setActive(
      bool? value,
      ) async {
    _selectedActive = value;

    _currentPage = 0;

    await loadHospitals();
  }

  // ==========================================================
  // CLEAR FILTERS
  // ==========================================================

  Future<void> clearFilters() async {
    _searchQuery = '';

    _selectedHospitalType = null;

    _selectedHospitalStatus = null;

    _selectedVerificationStatus = null;

    _selectedActive = null;

    _currentPage = 0;

    await loadHospitals();
  }

  // ==========================================================
  // GET SINGLE HOSPITAL
  // ==========================================================

  Future<void> loadHospital(
      int hospitalId,
      ) async {
    _isLoadingDetails = true;

    _errorMessage = null;

    notifyListeners();

    try {
      _selectedHospital =
      await _apiService.getHospital(
        hospitalId,
      );
    } catch (e) {
      _errorMessage =
          e.toString();
    } finally {
      _isLoadingDetails = false;

      notifyListeners();
    }
  }

  // ==========================================================
  // SELECT HOSPITAL
  // ==========================================================

  void selectHospital(
      AdminHospitalModel hospital,
      ) {
    _selectedHospital = hospital;

    notifyListeners();
  }

  // ==========================================================
  // CLEAR SELECTED HOSPITAL
  // ==========================================================

  void clearSelectedHospital() {
    _selectedHospital = null;

    notifyListeners();
  }

  // ==========================================================
  // UPDATE HOSPITAL
  // ==========================================================

  Future<bool> updateHospital(
      int hospitalId,
      Map<String, dynamic> data,
      ) async {
    _isUpdating = true;

    _errorMessage = null;

    notifyListeners();

    try {
      final updatedHospital =
      await _apiService.updateHospital(
        hospitalId,
        data,
      );

      _selectedHospital =
          updatedHospital;

      final index =
      _hospitals.indexWhere(
            (hospital) =>
        hospital.id == hospitalId,
      );

      if (index != -1) {
        _hospitals[index] =
            updatedHospital;
      }

      return true;
    } catch (e) {
      _errorMessage =
          e.toString();

      return false;
    } finally {
      _isUpdating = false;

      notifyListeners();
    }
  }

  // ==========================================================
  // UPDATE ACTIVE STATUS
  // ==========================================================

  Future<bool> updateHospitalActiveStatus(
      int hospitalId,
      bool active,
      ) async {
    _isUpdating = true;

    _errorMessage = null;

    notifyListeners();

    try {
      final updatedHospital =
      await _apiService.updateActiveStatus(
        hospitalId,
        active,
      );

      _selectedHospital =
          updatedHospital;

      final index =
      _hospitals.indexWhere(
            (hospital) =>
        hospital.id == hospitalId,
      );

      if (index != -1) {
        _hospitals[index] =
            updatedHospital;
      }

      return true;
    } catch (e) {
      _errorMessage =
          e.toString();

      return false;
    } finally {
      _isUpdating = false;

      notifyListeners();
    }
  }

  // ==========================================================
  // NEXT PAGE
  // ==========================================================

  Future<void> nextPage() async {
    if (!_hasNext ||
        _isLoading) {
      return;
    }

    _currentPage++;

    await loadHospitals();
  }

  // ==========================================================
  // PREVIOUS PAGE
  // ==========================================================

  Future<void> previousPage() async {
    if (!_hasPrevious ||
        _isLoading) {
      return;
    }

    if (_currentPage > 0) {
      _currentPage--;
    }

    await loadHospitals();
  }

  // ==========================================================
  // GO TO PAGE
  // ==========================================================

  Future<void> goToPage(
      int page,
      ) async {
    if (page < 0 ||
        page >= _totalPages ||
        _isLoading) {
      return;
    }

    _currentPage = page;

    await loadHospitals();
  }

  // ==========================================================
  // REFRESH
  // ==========================================================

  Future<void> refreshHospitals() async {
    await loadHospitals();
  }

  // ==========================================================
  // CLEAR ERROR
  // ==========================================================

  void clearError() {
    _errorMessage = null;

    notifyListeners();
  }
}