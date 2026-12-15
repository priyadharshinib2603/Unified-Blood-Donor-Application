import 'dart:convert';

import '../../../core/api/api_client.dart';

import '../models/ai_recommendation_model.dart';
import '../models/hospital_dashboard_response.dart';
import '../models/hospital_model.dart';
import '../models/hospital_profile_response.dart';
import '../models/hospital_statistics_response.dart';
import '../models/hospital_blood_request_response.dart';

class HospitalApiService {

  // ==========================================
  // API CLIENT
  // ==========================================

  final ApiClient _apiClient =
      ApiClient.instance;


  // ==========================================
  // MY HOSPITAL DASHBOARD
  // ==========================================

  Future<HospitalDashboardResponse>
  getMyHospitalDashboard() async {

    final response =
    await _apiClient.get(
      "/api/hospitals/my-dashboard",
      authenticated: true,
    );

    print(
      "========== HOSPITAL DASHBOARD ==========",
    );

    print(
      "Status Code: ${response.statusCode}",
    );

    print(
      "Response: ${response.body}",
    );

    print(
      "========================================",
    );


    if (response.statusCode == 200) {

      return HospitalDashboardResponse
          .fromJson(
        jsonDecode(response.body),
      );
    }


    if (response.statusCode == 401 ||
        response.statusCode == 403) {

      throw Exception(
        "Session expired. Please login again.",
      );
    }


    throw Exception(
      "Failed to load hospital dashboard "
          "(${response.statusCode})",
    );
  }


  // ==========================================
  // GET ALL HOSPITALS
  // ==========================================

  Future<List<HospitalModel>>
  getAllHospitals() async {

    final response =
    await _apiClient.get(
      "/api/hospitals",
      authenticated: true,
    );

    print(
      "========== ALL HOSPITALS ==========",
    );

    print(
      "Status Code: ${response.statusCode}",
    );

    print(
      "Response: ${response.body}",
    );

    print(
      "===================================",
    );


    if (response.statusCode == 200) {

      final List<dynamic> data =
      jsonDecode(response.body);

      return data
          .map(
            (json) =>
            HospitalModel.fromJson(
              json as Map<String, dynamic>,
            ),
      )
          .toList();
    }


    if (response.statusCode == 401 ||
        response.statusCode == 403) {

      throw Exception(
        "Session expired. Please login again.",
      );
    }


    throw Exception(
      "Failed to load hospitals "
          "(${response.statusCode})",
    );
  }


  // ==========================================
  // MY HOSPITAL PROFILE
  // ==========================================

  Future<HospitalProfileResponse>
  getMyHospitalProfile() async {

    final response =
    await _apiClient.get(
      "/api/hospitals/my-profile",
      authenticated: true,
    );

    print(
      "========== HOSPITAL PROFILE ==========",
    );

    print(
      "Status Code: ${response.statusCode}",
    );

    print(
      "Response: ${response.body}",
    );

    print(
      "======================================",
    );


    if (response.statusCode == 200) {

      return HospitalProfileResponse
          .fromJson(
        jsonDecode(response.body),
      );
    }


    if (response.statusCode == 401 ||
        response.statusCode == 403) {

      throw Exception(
        "Session expired. Please login again.",
      );
    }


    if (response.statusCode == 404) {

      throw Exception(
        "Hospital profile not found.",
      );
    }


    throw Exception(
      "Failed to load hospital profile "
          "(${response.statusCode})",
    );
  }


  // ==========================================
  // UPDATE MY HOSPITAL PROFILE
  // ==========================================

  Future<HospitalProfileResponse>
  updateHospital(
      int id,
      Map<String, dynamic> data,
      ) async {

    final response =
    await _apiClient.put(
      "/api/hospitals/$id",
      data,
      authenticated: true,
    );

    print(
      "========== UPDATE HOSPITAL PROFILE ==========",
    );

    print(
      "Status Code: ${response.statusCode}",
    );

    print(
      "Response: ${response.body}",
    );

    print(
      "==============================================",
    );


    if (response.statusCode == 200) {

      return HospitalProfileResponse
          .fromJson(
        jsonDecode(response.body),
      );
    }


    if (response.statusCode == 400) {

      throw Exception(
        "Invalid hospital information. "
            "Please check your details.",
      );
    }


    if (response.statusCode == 401 ||
        response.statusCode == 403) {

      throw Exception(
        "Session expired. Please login again.",
      );
    }


    if (response.statusCode == 404) {

      throw Exception(
        "Hospital profile not found.",
      );
    }


    throw Exception(
      "Failed to update hospital profile "
          "(${response.statusCode})",
    );
  }


  // ==========================================
  // MY HOSPITAL STATISTICS
  // ==========================================

  Future<HospitalStatisticsResponse>
  getMyHospitalStatistics() async {

    final response =
    await _apiClient.get(
      "/api/hospitals/my-statistics",
      authenticated: true,
    );

    print(
      "========== HOSPITAL STATISTICS ==========",
    );

    print(
      "Status Code: ${response.statusCode}",
    );

    print(
      "Response: ${response.body}",
    );

    print(
      "=========================================",
    );


    if (response.statusCode == 200) {

      return HospitalStatisticsResponse
          .fromJson(
        jsonDecode(response.body),
      );
    }


    if (response.statusCode == 401 ||
        response.statusCode == 403) {

      throw Exception(
        "Session expired. Please login again.",
      );
    }


    if (response.statusCode == 404) {

      throw Exception(
        "Hospital statistics not found.",
      );
    }


    throw Exception(
      "Failed to load hospital statistics "
          "(${response.statusCode})",
    );
  }


  // ==========================================
  // MY BLOOD REQUESTS
  // ==========================================
  //
  // Backend:
  //
  // GET
  // /api/hospitals/my-blood-requests
  //
  // Returns only requests created by
  // the currently logged-in hospital.
  //
  // ==========================================

  Future<List<HospitalBloodRequestResponse>>
  getMyBloodRequests() async {

    final response =
    await _apiClient.get(
      "/api/hospitals/my-blood-requests",
      authenticated: true,
    );

    print(
      "========== MY BLOOD REQUESTS ==========",
    );

    print(
      "Status Code: ${response.statusCode}",
    );

    print(
      "Response: ${response.body}",
    );

    print(
      "=======================================",
    );


    if (response.statusCode == 200) {

      final List<dynamic> data =
      jsonDecode(response.body);

      return data
          .map(
            (json) =>
            HospitalBloodRequestResponse
                .fromJson(
              json as Map<String, dynamic>,
            ),
      )
          .toList();
    }


    if (response.statusCode == 401 ||
        response.statusCode == 403) {

      throw Exception(
        "Session expired. Please login again.",
      );
    }


    if (response.statusCode == 404) {

      throw Exception(
        "No hospital blood requests found.",
      );
    }


    throw Exception(
      "Failed to load blood requests "
          "(${response.statusCode})",
    );
  }


  // ==========================================
  // CREATE BLOOD REQUEST
  // ==========================================
  //
  // Backend:
  //
  // POST
  // /api/hospitals/my-blood-requests
  //
  // Hospital is identified using the
  // authenticated user's JWT.
  //
  // AI fields are NOT sent from Flutter.
  //
  // ==========================================

  Future<HospitalBloodRequestResponse>
  createBloodRequest(
      Map<String, dynamic> data,
      ) async {

    final response =
    await _apiClient.post(
      "/api/hospitals/my-blood-requests",
      data,
      authenticated: true,
    );

    print(
      "========== CREATE BLOOD REQUEST ==========",
    );

    print(
      "Status Code: ${response.statusCode}",
    );

    print(
      "Response: ${response.body}",
    );

    print(
      "==========================================",
    );


    if (response.statusCode == 201) {

      return HospitalBloodRequestResponse
          .fromJson(
        jsonDecode(response.body),
      );
    }


    if (response.statusCode == 400) {

      throw Exception(
        "Invalid blood request information. "
            "Please check all required details.",
      );
    }


    if (response.statusCode == 401 ||
        response.statusCode == 403) {

      throw Exception(
        "Session expired. Please login again.",
      );
    }


    if (response.statusCode == 404) {

      throw Exception(
        "Active hospital not found.",
      );
    }


    throw Exception(
      "Failed to create blood request "
          "(${response.statusCode})",
    );
  }


  // ==========================================
  // GET AI DONOR RECOMMENDATIONS
  // ==========================================
  //
  // Backend:
  //
  // GET
  // /api/hospitals/my-blood-requests/{id}
  // /ai-recommendations
  //
  // Example:
  //
  // /api/hospitals/my-blood-requests/1
  // /ai-recommendations
  //
  // IMPORTANT:
  //
  // requestId MUST be the actual database ID
  // of the BloodRequest.
  //
  // requestId = 0 is invalid.
  //
  // ==========================================

  Future<AIRecommendationModel>
  getAIRecommendations(
      int requestId,
      ) async {

    // ==========================================
    // VALIDATE REQUEST ID BEFORE API CALL
    // ==========================================

    if (requestId <= 0) {

      print(
        "========== INVALID AI REQUEST ID ==========",
      );

      print(
        "Received Request ID: $requestId",
      );

      print(
        "The actual BloodRequest database ID "
            "must be greater than 0.",
      );

      print(
        "============================================",
      );

      throw Exception(
        "Invalid blood request ID. "
            "Please select a valid blood request.",
      );
    }


    // ==========================================
    // BUILD ENDPOINT
    // ==========================================

    final endpoint =
        "/api/hospitals/my-blood-requests/"
        "$requestId/ai-recommendations";


    // ==========================================
    // REQUEST LOG
    // ==========================================

    print(
      "========== AI RECOMMENDATIONS REQUEST ==========",
    );

    print(
      "Request ID: $requestId",
    );

    print(
      "Endpoint: $endpoint",
    );

    print(
      "===============================================",
    );


    // ==========================================
    // API CALL
    // ==========================================

    final response =
    await _apiClient.get(
      endpoint,
      authenticated: true,
    );


    // ==========================================
    // RESPONSE LOG
    // ==========================================

    print(
      "========== AI RECOMMENDATIONS RESPONSE ==========",
    );

    print(
      "Status Code: ${response.statusCode}",
    );

    print(
      "Response: ${response.body}",
    );

    print(
      "=================================================",
    );


    // ==========================================
    // SUCCESS
    // ==========================================

    if (response.statusCode == 200) {

      try {

        final dynamic decoded =
        jsonDecode(response.body);

        if (decoded is! Map<String, dynamic>) {

          throw Exception(
            "Invalid AI recommendation response format.",
          );
        }


        return AIRecommendationModel
            .fromJson(decoded);

      } catch (e) {

        print(
          "AI response parsing error: $e",
        );

        throw Exception(
          "Received an invalid AI recommendation "
              "response from the server.",
        );
      }
    }


    // ==========================================
    // BAD REQUEST
    // ==========================================

    if (response.statusCode == 400) {

      String message =
          "Invalid blood request for AI recommendations.";


      // Try to read backend error response.
      try {

        final dynamic errorData =
        jsonDecode(response.body);

        if (errorData is Map<String, dynamic>) {

          final dynamic backendMessage =
              errorData["message"] ??
                  errorData["error"] ??
                  errorData["detail"];


          if (backendMessage != null &&
              backendMessage
                  .toString()
                  .trim()
                  .isNotEmpty) {

            message =
                backendMessage.toString();
          }
        }

      } catch (_) {

        // Keep default message if response
        // is not valid JSON.
      }


      print(
        "AI recommendation 400 error: $message",
      );


      throw Exception(
        message,
      );
    }


    // ==========================================
    // UNAUTHORIZED / FORBIDDEN
    // ==========================================

    if (response.statusCode == 401 ||
        response.statusCode == 403) {

      throw Exception(
        "Session expired. Please login again.",
      );
    }


    // ==========================================
    // REQUEST NOT FOUND
    // ==========================================

    if (response.statusCode == 404) {

      throw Exception(
        "Blood request not found "
            "or does not belong to this hospital.",
      );
    }


    // ==========================================
    // SERVER ERROR
    // ==========================================

    if (response.statusCode >= 500) {

      throw Exception(
        "AI recommendation service is "
            "temporarily unavailable.",
      );
    }


    // ==========================================
    // OTHER ERROR
    // ==========================================

    throw Exception(
      "Failed to get AI recommendations "
          "(${response.statusCode})",
    );
  }


  // ==========================================
  // FULFILL BLOOD REQUEST
  // ==========================================
  //
  // PENDING → FULFILLED
  //
  // Backend:
  //
  // PUT /requests/{id}/fulfill
  //
  // ==========================================

  Future<HospitalBloodRequestResponse>
  fulfillBloodRequest(
      int requestId,
      ) async {

    if (requestId <= 0) {

      throw Exception(
        "Invalid blood request ID.",
      );
    }


    final response =
    await _apiClient.put(
      "/requests/$requestId/fulfill",
      {},
      authenticated: true,
    );

    print(
      "========== FULFILL BLOOD REQUEST ==========",
    );

    print(
      "Request ID: $requestId",
    );

    print(
      "Status Code: ${response.statusCode}",
    );

    print(
      "Response: ${response.body}",
    );

    print(
      "============================================",
    );


    if (response.statusCode == 200) {

      return HospitalBloodRequestResponse
          .fromJson(
        jsonDecode(response.body),
      );
    }


    if (response.statusCode == 400) {

      throw Exception(
        "This blood request cannot be fulfilled "
            "in its current status.",
      );
    }


    if (response.statusCode == 401 ||
        response.statusCode == 403) {

      throw Exception(
        "Session expired. Please login again.",
      );
    }


    if (response.statusCode == 404) {

      throw Exception(
        "Blood request not found.",
      );
    }


    throw Exception(
      "Failed to fulfill blood request "
          "(${response.statusCode})",
    );
  }


  // ==========================================
  // COMPLETE BLOOD REQUEST
  // ==========================================
  //
  // FULFILLED → COMPLETED
  //
  // Backend:
  //
  // PUT /requests/{id}/complete
  //
  // ==========================================

  Future<HospitalBloodRequestResponse>
  completeBloodRequest(
      int requestId,
      ) async {

    if (requestId <= 0) {

      throw Exception(
        "Invalid blood request ID.",
      );
    }


    final response =
    await _apiClient.put(
      "/requests/$requestId/complete",
      {},
      authenticated: true,
    );

    print(
      "========== COMPLETE BLOOD REQUEST ==========",
    );

    print(
      "Request ID: $requestId",
    );

    print(
      "Status Code: ${response.statusCode}",
    );

    print(
      "Response: ${response.body}",
    );

    print(
      "=============================================",
    );


    if (response.statusCode == 200) {

      return HospitalBloodRequestResponse
          .fromJson(
        jsonDecode(response.body),
      );
    }


    if (response.statusCode == 400) {

      throw Exception(
        "This blood request cannot be completed "
            "in its current status.",
      );
    }


    if (response.statusCode == 401 ||
        response.statusCode == 403) {

      throw Exception(
        "Session expired. Please login again.",
      );
    }


    if (response.statusCode == 404) {

      throw Exception(
        "Blood request not found.",
      );
    }


    throw Exception(
      "Failed to complete blood request "
          "(${response.statusCode})",
    );
  }
}