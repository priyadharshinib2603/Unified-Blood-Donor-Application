import 'package:flutter/material.dart';

import '../../../core/storage/secure_storage_service.dart';

import '../models/donor_register_request.dart';
import '../models/donor_register_response.dart';

import '../models/hospital_register_request.dart';
import '../models/hospital_register_response.dart';

import '../models/login_request_model.dart';
import '../models/login_response_model.dart';

import '../repositories/auth_repository.dart';

class AuthProvider extends ChangeNotifier {
  // ==========================================
  // REPOSITORY
  // ==========================================

  final AuthRepository _repository = AuthRepository();

  // ==========================================
  // STATE
  // ==========================================

  bool _isLoading = false;
  bool _isLoggedIn = false;

  LoginResponseModel? _currentUser;

  DonorRegisterResponse? _donorRegisterResponse;

  HospitalRegisterResponse? _hospitalRegisterResponse;

  // ==========================================
  // GETTERS
  // ==========================================

  bool get isLoading => _isLoading;

  bool get isLoggedIn => _isLoggedIn;

  LoginResponseModel? get currentUser => _currentUser;

  DonorRegisterResponse? get donorRegisterResponse =>
      _donorRegisterResponse;

  HospitalRegisterResponse? get hospitalRegisterResponse =>
      _hospitalRegisterResponse;

  // ==========================================
  // LOGIN
  // ==========================================

  Future<void> login(
      LoginRequestModel request,
      ) async {
    try {
      _isLoading = true;
      notifyListeners();

      debugPrint("==========================================");
      debugPrint("LOGIN");
      debugPrint("==========================================");

      final response = await _repository.login(request);

      // ========================================
      // SAVE JWT TOKEN
      // ========================================

      await SecureStorageService.instance.saveToken(
        response.token,
      );

      // ========================================
      // SAVE EMAIL
      // ========================================

      await SecureStorageService.instance.saveEmail(
        response.email,
      );

      // ========================================
      // SAVE ROLE
      // ========================================

      await SecureStorageService.instance.saveRole(
        response.role,
      );

      // ========================================
      // UPDATE STATE
      // ========================================

      _currentUser = response;

      _isLoggedIn = true;

      debugPrint("Login successful.");
      debugPrint("Email: ${response.email}");
      debugPrint("Role: ${response.role}");
    } catch (e) {
      debugPrint("Login failed: $e");
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ==========================================
  // DONOR REGISTER
  // ==========================================

  Future<void> registerDonor(
      DonorRegisterRequest request,
      ) async {
    try {
      _isLoading = true;
      notifyListeners();

      debugPrint("==========================================");
      debugPrint("DONOR REGISTRATION");
      debugPrint("==========================================");

      final response =
      await _repository.registerDonor(request);

      _donorRegisterResponse = response;

      debugPrint(
        "Donor registration completed successfully.",
      );
    } catch (e) {
      debugPrint(
        "Donor registration failed: $e",
      );

      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ==========================================
  // BACKWARD COMPATIBILITY
  // ==========================================

  Future<void> register(
      DonorRegisterRequest request,
      ) async {
    return registerDonor(request);
  }

  // ==========================================
  // HOSPITAL REGISTER
  // ==========================================

  Future<void> registerHospital(
      HospitalRegisterRequest request,
      ) async {
    try {
      _isLoading = true;
      notifyListeners();

      debugPrint("==========================================");
      debugPrint("HOSPITAL REGISTRATION");
      debugPrint("==========================================");

      final response =
      await _repository.registerHospital(request);

      _hospitalRegisterResponse = response;

      debugPrint(
        "Hospital registration completed successfully.",
      );

      debugPrint(
        "Hospital ID: ${response.id}",
      );

      debugPrint(
        "Hospital Name: ${response.hospitalName}",
      );

      debugPrint(
        "Verification Status: "
            "${response.verificationStatus}",
      );
    } catch (e) {
      debugPrint(
        "Hospital registration failed: $e",
      );

      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ==========================================
  // LOGOUT
  // ==========================================

  Future<void> logout() async {
    await SecureStorageService.instance.clearSession();

    _currentUser = null;

    _donorRegisterResponse = null;

    _hospitalRegisterResponse = null;

    _isLoggedIn = false;

    notifyListeners();
  }
// ==========================================
// FORGOT PASSWORD
// ==========================================

  Future<void> forgotPassword(
      String email,
      ) async {

    try {

      _isLoading = true;
      notifyListeners();

      debugPrint(
        "Sending password recovery OTP to: $email",
      );

      await _repository.forgotPassword(email);

    } catch (e) {

      debugPrint(
        "Forgot password failed: $e",
      );

      rethrow;

    } finally {

      _isLoading = false;
      notifyListeners();
    }
  }


// ==========================================
// VERIFY OTP AND LOGIN
// ==========================================

  Future<void> verifyOtp(
      String email,
      String otp,
      ) async {

    try {

      _isLoading = true;
      notifyListeners();

      debugPrint(
        "Verifying OTP for: $email",
      );

      final response =
      await _repository.verifyOtp(
        email,
        otp,
      );

      // ========================================
      // SAVE JWT
      // ========================================

      await SecureStorageService.instance.saveToken(
        response.token,
      );

      // ========================================
      // SAVE EMAIL
      // ========================================

      await SecureStorageService.instance.saveEmail(
        response.email,
      );

      // ========================================
      // SAVE ROLE
      // ========================================

      await SecureStorageService.instance.saveRole(
        response.role,
      );

      // ========================================
      // UPDATE AUTH STATE
      // ========================================

      _currentUser = response;

      _isLoggedIn = true;

      debugPrint(
        "OTP verification successful.",
      );

      debugPrint(
        "Email: ${response.email}",
      );

      debugPrint(
        "Role: ${response.role}",
      );

    } catch (e) {

      debugPrint(
        "OTP verification failed: $e",
      );

      rethrow;

    } finally {

      _isLoading = false;
      notifyListeners();
    }
  }
  // ==========================================
  // AUTO LOGIN
  // ==========================================

  Future<bool> autoLogin() async {
    try {
      // ========================================
      // GET TOKEN
      // ========================================

      final token =
      await SecureStorageService.instance.getToken();

      if (token == null || token.isEmpty) {
        _isLoggedIn = false;

        notifyListeners();

        return false;
      }

      // ========================================
      // GET EMAIL
      // ========================================

      final email =
      await SecureStorageService.instance.getEmail();

      // ========================================
      // GET ROLE
      // ========================================

      final role =
      await SecureStorageService.instance.getRole();

      // ========================================
      // RESTORE USER
      // ========================================

      _currentUser = LoginResponseModel(
        token: token,
        email: email ?? "",
        role: role ?? "",
        message: "",
      );

      _isLoggedIn = true;

      notifyListeners();

      debugPrint("Auto login successful.");
      debugPrint("Email: ${email ?? ""}");
      debugPrint("Role: ${role ?? ""}");

      return true;
    } catch (e) {
      debugPrint(
        "Auto login failed: $e",
      );

      _isLoggedIn = false;

      notifyListeners();

      return false;
    }
  }
  // ==========================================
// VERIFY FORGOT PASSWORD OTP
// ==========================================

  Future<void> verifyForgotPasswordOtp(
      String email,
      String otp,
      ) async {
    try {
      _isLoading = true;
      notifyListeners();

      debugPrint("==========================================");
      debugPrint("VERIFY FORGOT PASSWORD OTP");
      debugPrint("==========================================");

      final response =
      await _repository.verifyForgotPasswordOtp(
        email,
        otp,
      );

      // ========================================
      // SAVE JWT TOKEN
      // ========================================

      await SecureStorageService.instance.saveToken(
        response.token,
      );

      // ========================================
      // SAVE EMAIL
      // ========================================

      await SecureStorageService.instance.saveEmail(
        response.email,
      );

      // ========================================
      // SAVE ROLE
      // ========================================

      await SecureStorageService.instance.saveRole(
        response.role,
      );

      // ========================================
      // UPDATE AUTH STATE
      // ========================================

      _currentUser = response;

      _isLoggedIn = true;

      debugPrint(
        "Forgot password OTP login successful.",
      );

      debugPrint(
        "Email: ${response.email}",
      );

      debugPrint(
        "Role: ${response.role}",
      );
    } catch (e) {
      debugPrint(
        "Forgot password OTP login failed: $e",
      );

      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

}