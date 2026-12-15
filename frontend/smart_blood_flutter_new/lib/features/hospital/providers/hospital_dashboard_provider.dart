import 'package:flutter/material.dart';

import '../models/hospital_dashboard_response.dart';
import '../repositories/hospital_repository.dart';

class HospitalDashboardProvider
    extends ChangeNotifier {

  final HospitalRepository _repository =
  HospitalRepository();

  HospitalDashboardResponse? _dashboard;

  bool _isLoading = false;

  String? _error;

  // ==========================================
  // Getters
  // ==========================================

  HospitalDashboardResponse? get dashboard =>
      _dashboard;

  bool get isLoading => _isLoading;

  String? get error => _error;

  // ==========================================
  // LOAD DASHBOARD
  // ==========================================

  Future<void> loadDashboard() async {

    try {

      _isLoading = true;
      _error = null;

      notifyListeners();

      _dashboard =
      await _repository
          .getMyHospitalDashboard();

    } catch (e) {

      _error = e.toString();

      debugPrint(
        "Hospital Dashboard Error: $e",
      );

    } finally {

      _isLoading = false;

      notifyListeners();
    }
  }
}