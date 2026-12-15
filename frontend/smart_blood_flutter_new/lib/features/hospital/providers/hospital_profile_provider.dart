import 'package:flutter/material.dart';

import '../models/hospital_profile_response.dart';
import '../repositories/hospital_repository.dart';

class HospitalProfileProvider extends ChangeNotifier {
  final HospitalRepository _repository =
  HospitalRepository();

  HospitalProfileResponse? _profile;

  bool _isLoading = false;

  String? _error;

  // ==========================================
  // GETTERS
  // ==========================================

  HospitalProfileResponse? get profile =>
      _profile;

  bool get isLoading =>
      _isLoading;

  String? get error =>
      _error;

  // ==========================================
  // LOAD HOSPITAL PROFILE
  // ==========================================

  Future<void> loadProfile() async {
    try {
      print(
        "========== PROFILE PROVIDER ==========",
      );

      print(
        "STEP 1: loadProfile() called",
      );

      _isLoading = true;
      _error = null;

      notifyListeners();

      print(
        "STEP 2: Calling repository",
      );

      final response =
      await _repository.getMyHospitalProfile();

      print(
        "STEP 3: Repository returned",
      );

      print(
        "Hospital ID: ${response.id}",
      );

      print(
        "Hospital Name: ${response.hospitalName}",
      );

      _profile = response;

      print(
        "STEP 4: Profile assigned",
      );

      print(
        "======================================",
      );
    } catch (e) {
      print(
        "========== PROFILE ERROR ==========",
      );

      print(
        "ERROR: $e",
      );

      print(
        "===================================",
      );

      _error = e.toString();
    } finally {
      _isLoading = false;

      notifyListeners();
    }
  }

  // ==========================================
  // UPDATE HOSPITAL PROFILE
  // ==========================================

  Future<bool> updateProfile(
      Map<String, dynamic> data,
      ) async {
    try {
      print(
        "========== PROFILE UPDATE ==========",
      );

      print(
        "STEP 1: Update profile called",
      );

      _isLoading = true;
      _error = null;

      notifyListeners();

      // ==========================================
      // Check Existing Profile
      // ==========================================

      if (_profile == null) {
        throw Exception(
          "Hospital profile is not loaded.",
        );
      }

      print(
        "Hospital ID: ${_profile!.id}",
      );

      print(
        "STEP 2: Calling repository update",
      );

      // ==========================================
      // Update Hospital
      // ==========================================

      final updatedProfile =
      await _repository.updateHospital(
        _profile!.id,
        data,
      );

      print(
        "STEP 3: Repository update successful",
      );

      // ==========================================
      // Update Local Profile
      // ==========================================

      _profile = updatedProfile;

      print(
        "STEP 4: Local profile updated",
      );

      print(
        "Updated Hospital Name: "
            "${updatedProfile.hospitalName}",
      );

      print(
        "====================================",
      );

      return true;
    } catch (e) {
      print(
        "========== PROFILE UPDATE ERROR ==========",
      );

      print(
        "ERROR: $e",
      );

      print(
        "==========================================",
      );

      _error = e.toString();

      return false;
    } finally {
      _isLoading = false;

      notifyListeners();
    }
  }
}