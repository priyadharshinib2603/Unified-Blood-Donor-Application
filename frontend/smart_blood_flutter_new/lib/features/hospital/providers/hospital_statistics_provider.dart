import 'package:flutter/material.dart';

import '../models/hospital_statistics_response.dart';
import '../repositories/hospital_repository.dart';

class HospitalStatisticsProvider extends ChangeNotifier {
  final HospitalRepository _repository =
  HospitalRepository();

  HospitalStatisticsResponse? _statistics;

  bool _isLoading = false;

  String? _error;

  // ==========================================
  // GETTERS
  // ==========================================

  HospitalStatisticsResponse? get statistics =>
      _statistics;

  bool get isLoading => _isLoading;

  String? get error => _error;

  // ==========================================
  // LOAD HOSPITAL STATISTICS
  // ==========================================

  Future<void> loadStatistics() async {
    try {
      print(
        "========== STATISTICS PROVIDER ==========",
      );

      print(
        "STEP 1: loadStatistics() called",
      );

      _isLoading = true;
      _error = null;

      notifyListeners();

      print(
        "STEP 2: Calling repository",
      );

      final response =
      await _repository
          .getMyHospitalStatistics();

      print(
        "STEP 3: Repository returned",
      );

      print(
        "Hospital ID: ${response.id}",
      );

      print(
        "Hospital Name: ${response.hospitalName}",
      );

      print(
        "Total Blood Requests: "
            "${response.totalBloodRequests}",
      );

      print(
        "Successful Matches: "
            "${response.successfulMatches}",
      );

      print(
        "AI Priority Score: "
            "${response.aiPriorityScore}",
      );

      _statistics = response;

      print(
        "STEP 4: Statistics assigned",
      );

      print(
        "==========================================",
      );
    } catch (e) {
      print(
        "========== STATISTICS ERROR ==========",
      );

      print(
        "ERROR: $e",
      );

      print(
        "======================================",
      );

      _error = e.toString();
    } finally {
      _isLoading = false;

      notifyListeners();
    }
  }
}