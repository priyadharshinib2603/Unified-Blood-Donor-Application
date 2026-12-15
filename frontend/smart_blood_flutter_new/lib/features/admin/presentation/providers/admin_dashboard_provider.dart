import 'package:flutter/foundation.dart';

import '../../models/admin_dashboard_model.dart';
import '../../services/admin_dashboard_api_service.dart';

class AdminDashboardProvider extends ChangeNotifier {
  // ==========================================================
  // API SERVICE
  // ==========================================================

  final AdminDashboardApiService _apiService =
      AdminDashboardApiService.instance;

  // ==========================================================
  // STATE
  // ==========================================================

  AdminDashboardModel? _dashboard;

  bool _isLoading = false;

  String? _errorMessage;

  // ==========================================================
  // GETTERS
  // ==========================================================

  AdminDashboardModel? get dashboard => _dashboard;

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  bool get hasData => _dashboard != null;

  // ==========================================================
  // LOAD DASHBOARD
  // ==========================================================

  Future<void> loadDashboard() async {
    _isLoading = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final data =
      await _apiService.getDashboard();

      _dashboard = data;
    } catch (e) {
      _errorMessage =
      'Unable to load admin dashboard.';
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
  // CLEAR STATE
  // ==========================================================

  void clearDashboard() {
    _dashboard = null;
    _errorMessage = null;

    notifyListeners();
  }
}