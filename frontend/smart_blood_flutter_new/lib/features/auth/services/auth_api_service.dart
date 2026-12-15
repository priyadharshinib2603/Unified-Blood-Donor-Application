import 'dart:convert';

import '../../../core/api/api_client.dart';

import '../models/donor_register_request.dart';
import '../models/donor_register_response.dart';

import '../models/hospital_register_request.dart';
import '../models/hospital_register_response.dart';

import '../models/login_request_model.dart';
import '../models/login_response_model.dart';

class AuthApiService {
  final ApiClient _apiClient = ApiClient.instance;

  // ==========================================
  // LOGIN
  // ==========================================

  Future<LoginResponseModel> login(
      LoginRequestModel request,
      ) async {
    final response = await _apiClient.post(
      "/api/auth/login",
      request.toJson(),
    );

    print("========== LOGIN RESPONSE ==========");
    print("Status Code: ${response.statusCode}");
    print("Response Body: ${response.body}");
    print("====================================");

    // ------------------------------------------
    // Success
    // ------------------------------------------

    if (response.statusCode == 200) {
      return LoginResponseModel.fromJson(
        jsonDecode(response.body),
      );
    }

    // ------------------------------------------
    // Unauthorized
    // ------------------------------------------

    if (response.statusCode == 401) {
      throw Exception(
        "Invalid email or password.",
      );
    }

    // ------------------------------------------
    // Other Errors
    // ------------------------------------------

    throw Exception(
      "Login failed "
          "(${response.statusCode}): ${response.body}",
    );
  }
  // ==========================================
  // FORGOT PASSWORD - SEND OTP
  // ==========================================

  Future<void> sendForgotPasswordOtp(
      String email,
      ) async {

    print("==========================================");
    print("       FORGOT PASSWORD - SEND OTP");
    print("==========================================");

    print("Email: $email");

    final response = await _apiClient.post(
      "/api/auth/forgot-password",
      {
        "email": email,
      },
    );

    print("Status Code: ${response.statusCode}");
    print("Response Body: ${response.body}");

    print("==========================================");

    // ------------------------------------------
    // Success
    // ------------------------------------------

    if (response.statusCode == 200) {
      return;
    }

    // ------------------------------------------
    // Email Not Found
    // ------------------------------------------

    if (response.statusCode == 404) {
      throw Exception(
        "No account found with this email address.",
      );
    }

    // ------------------------------------------
    // Other Errors
    // ------------------------------------------

    throw Exception(
      "Failed to send OTP "
          "(${response.statusCode}): ${response.body}",
    );
  }
  // ==========================================
// FORGOT PASSWORD - VERIFY OTP
// ==========================================

  Future<LoginResponseModel> verifyForgotPasswordOtp(
      String email,
      String otp,
      ) async {

    print("==========================================");
    print("       FORGOT PASSWORD - VERIFY OTP");
    print("==========================================");

    print("Email: $email");
    print("OTP: $otp");

    final response = await _apiClient.post(
      "/api/auth/forgot-password/verify-otp",
      {
        "email": email.trim(),
        "otp": otp.trim(),
      },
    );

    print("Status Code: ${response.statusCode}");
    print("Response Body: ${response.body}");

    print("==========================================");

    // ------------------------------------------
    // SUCCESS
    // ------------------------------------------

    if (response.statusCode == 200) {

      return LoginResponseModel.fromJson(
        jsonDecode(response.body),
      );
    }

    // ------------------------------------------
    // INVALID OTP
    // ------------------------------------------

    if (response.statusCode == 400) {
      throw Exception(
        "Invalid or expired OTP.",
      );
    }

    // ------------------------------------------
    // EMAIL NOT FOUND
    // ------------------------------------------

    if (response.statusCode == 404) {
      throw Exception(
        "No account found with this email address.",
      );
    }

    // ------------------------------------------
    // OTHER ERRORS
    // ------------------------------------------

    throw Exception(
      "OTP verification failed "
          "(${response.statusCode}): ${response.body}",
    );
  }
// ==========================================
// FORGOT PASSWORD - SEND OTP
// ==========================================

  Future<void> forgotPassword(
      String email,
      ) async {

    final response = await _apiClient.post(
      "/api/auth/forgot-password",
      {
        "email": email.trim(),
      },
    );

    print("========== FORGOT PASSWORD RESPONSE ==========");
    print("Status Code: ${response.statusCode}");
    print("Response Body: ${response.body}");
    print("===============================================");

    if (response.statusCode == 200) {
      return;
    }

    if (response.statusCode == 401) {
      throw Exception(
        "No account found with this email address.",
      );
    }

    if (response.statusCode == 400) {
      throw Exception(
        "Please enter a valid email address.",
      );
    }

    throw Exception(
      "Failed to send OTP "
          "(${response.statusCode}): ${response.body}",
    );
  }


// ==========================================
// VERIFY OTP
// ==========================================

  Future<LoginResponseModel> verifyOtp(
      String email,
      String otp,
      ) async {

    final response = await _apiClient.post(
      "/api/auth/verify-otp",
      {
        "email": email.trim(),
        "otp": otp.trim(),
      },
    );

    print("========== VERIFY OTP RESPONSE ==========");
    print("Status Code: ${response.statusCode}");
    print("Response Body: ${response.body}");
    print("==========================================");

    if (response.statusCode == 200) {

      return LoginResponseModel.fromJson(
        jsonDecode(response.body),
      );
    }

    if (response.statusCode == 401) {
      throw Exception(
        "Invalid or expired OTP.",
      );
    }

    if (response.statusCode == 400) {
      throw Exception(
        "Please enter the 6-digit OTP.",
      );
    }

    throw Exception(
      "OTP verification failed "
          "(${response.statusCode}): ${response.body}",
    );
  }
  // ==========================================
  // DONOR REGISTER
  // ==========================================

  Future<DonorRegisterResponse> registerDonor(
      DonorRegisterRequest request,
      ) async {
    print("========== DONOR REGISTRATION ==========");
    print("Request: ${request.toJson()}");

    final response = await _apiClient.post(
      "/api/donors/register",
      request.toJson(),
    );

    print("Status Code: ${response.statusCode}");
    print("Response Body: ${response.body}");
    print("=========================================");

    // ------------------------------------------
    // Success
    // ------------------------------------------

    if (response.statusCode == 201) {
      return DonorRegisterResponse.fromJson(
        jsonDecode(response.body),
      );
    }

    // ------------------------------------------
    // Validation Error
    // ------------------------------------------

    if (response.statusCode == 400) {
      throw Exception(
        "Donor registration failed: ${response.body}",
      );
    }

    // ------------------------------------------
    // Duplicate Resource
    // ------------------------------------------

    if (response.statusCode == 409) {
      throw Exception(
        "Donor registration failed: ${response.body}",
      );
    }

    // ------------------------------------------
    // Other Errors
    // ------------------------------------------

    throw Exception(
      "Donor registration failed "
          "(${response.statusCode}): ${response.body}",
    );
  }

  // ==========================================
  // HOSPITAL REGISTER
  // ==========================================

  Future<HospitalRegisterResponse> registerHospital(
      HospitalRegisterRequest request,
      ) async {
    print("==========================================");
    print("       HOSPITAL REGISTRATION REQUEST");
    print("==========================================");

    print("Endpoint:");
    print("/api/hospital/auth/register");

    print("Request Body:");
    print(
      const JsonEncoder.withIndent("  ").convert(
        request.toJson(),
      ),
    );

    print("==========================================");

    final response = await _apiClient.post(
      "/api/hospital/auth/register",
      request.toJson(),
    );

    print("==========================================");
    print("       HOSPITAL REGISTRATION RESPONSE");
    print("==========================================");

    print("Status Code:");
    print(response.statusCode);

    print("Response Body:");
    print(response.body);

    print("==========================================");

    // ------------------------------------------
    // Success
    // ------------------------------------------

    if (response.statusCode == 201) {
      return HospitalRegisterResponse.fromJson(
        jsonDecode(response.body),
      );
    }

    // ------------------------------------------
    // Bad Request / Validation Error
    // ------------------------------------------

    if (response.statusCode == 400) {
      throw Exception(
        "Hospital registration failed.\n"
            "Please check the entered details.\n\n"
            "${response.body}",
      );
    }

    // ------------------------------------------
    // Duplicate Email / Phone
    // ------------------------------------------

    if (response.statusCode == 409) {
      throw Exception(
        "Hospital registration failed.\n\n"
            "${response.body}",
      );
    }

    // ------------------------------------------
    // Unauthorized
    // ------------------------------------------

    if (response.statusCode == 401) {
      throw Exception(
        "Hospital registration is not authorized.",
      );
    }

    // ------------------------------------------
    // Server Error
    // ------------------------------------------

    if (response.statusCode >= 500) {
      throw Exception(
        "Server error while registering hospital.\n"
            "Please make sure the Spring Boot backend is running.",
      );
    }

    // ------------------------------------------
    // Other Errors
    // ------------------------------------------

    throw Exception(
      "Hospital registration failed "
          "(${response.statusCode}): ${response.body}",
    );
  }
}