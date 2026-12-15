import '../models/donor_register_request.dart';
import '../models/donor_register_response.dart';

import '../models/hospital_register_request.dart';
import '../models/hospital_register_response.dart';

import '../models/login_request_model.dart';
import '../models/login_response_model.dart';

import '../services/auth_api_service.dart';

class AuthRepository {
  final AuthApiService _apiService = AuthApiService();

  // ==========================================
  // LOGIN
  // ==========================================

  Future<LoginResponseModel> login(
      LoginRequestModel request,
      ) async {
    try {
      return await _apiService.login(request);
    } catch (e) {
      rethrow;
    }
  }

  // ==========================================
  // DONOR REGISTER
  // ==========================================

  Future<DonorRegisterResponse> registerDonor(
      DonorRegisterRequest request,
      ) async {
    try {
      print("========== DONOR REPOSITORY ==========");
      print("Calling AuthApiService.registerDonor()");

      final response =
      await _apiService.registerDonor(request);

      print("Donor registration API returned successfully");

      return response;
    } catch (e) {
      print("========== DONOR REPOSITORY ERROR ==========");
      print(e);
      rethrow;
    }
  }

  // ==========================================
  // HOSPITAL REGISTER
  // ==========================================

  Future<HospitalRegisterResponse> registerHospital(
      HospitalRegisterRequest request,
      ) async {
    try {
      print("==========================================");
      print("      HOSPITAL REPOSITORY");
      print("==========================================");

      print(
        "Calling AuthApiService.registerHospital()",
      );

      final response =
      await _apiService.registerHospital(request);

      print(
        "Hospital registration API returned successfully",
      );

      print("==========================================");

      return response;
    } catch (e) {
      print("==========================================");
      print("      HOSPITAL REPOSITORY ERROR");
      print("==========================================");

      print(e);

      print("==========================================");

      rethrow;
    }
  }
  // ==========================================
// FORGOT PASSWORD
// ==========================================

  Future<void> forgotPassword(
      String email,
      ) async {

    return _apiService.forgotPassword(email);
  }


// ==========================================
// VERIFY OTP
// ==========================================

  Future<LoginResponseModel> verifyOtp(
      String email,
      String otp,
      ) async {

    return _apiService.verifyOtp(
      email,
      otp,
    );
  }
  // ==========================================
  // FORGOT PASSWORD - SEND OTP
  // ==========================================

  Future<void> sendForgotPasswordOtp(
      String email,
      ) {
    return _apiService.sendForgotPasswordOtp(
      email,
    );
  }

  // ==========================================
  // FORGOT PASSWORD - VERIFY OTP
  // ==========================================
// ==========================================
// FORGOT PASSWORD - VERIFY OTP
// ==========================================

  Future<LoginResponseModel> verifyForgotPasswordOtp(
      String email,
      String otp,
      ) {
    return _apiService.verifyForgotPasswordOtp(
      email,
      otp,
    );
  }

}