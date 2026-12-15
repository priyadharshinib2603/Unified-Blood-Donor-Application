import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../../core/storage/secure_storage_service.dart';

import '../models/donor_emergency_response_model.dart';

class DonorEmergencyResponseApiService {
  // ==========================================================
  // BASE URL
  // ==========================================================

  static const String baseUrl = "http://localhost:8081";

  static const String endpoint =
      "/api/donor-emergency-responses";

  // ==========================================================
// JWT TOKEN
// ==========================================================

  Future<String?> _getJwtToken() async {
    final token =
    await SecureStorageService.instance.getToken();

    debugPrint(
      "==========================================",
    );

    debugPrint(
      "JWT TOKEN CHECK",
    );

    debugPrint(
      "JWT TOKEN EXISTS: ${token != null && token.isNotEmpty}",
    );

    if (token != null && token.isNotEmpty) {
      debugPrint(
        "JWT TOKEN LENGTH: ${token.length}",
      );
    }

    debugPrint(
      "==========================================",
    );

    return token;
  }

  // ==========================================================
  // COMMON HEADERS
  // ==========================================================

  Future<Map<String, String>> _getHeaders() async {
    final token = await _getJwtToken();

    if (token == null || token.isEmpty) {
      throw Exception(
        "Login session not found. Please login again.",
      );
    }

    return {
      "Content-Type": "application/json",
      "Accept": "application/json",
      "Authorization": "Bearer $token",
    };
  }

  // ==========================================================
  // CREATE RESPONSE
  // ==========================================================

  Future<DonorEmergencyResponseModel> createResponse({
    required int donorId,
    required int bloodRequestId,
    String responseStatus = "ACCEPTED",
  }) async {
    final uri = Uri.parse(
      "$baseUrl$endpoint",
    );

    try {
      final headers = await _getHeaders();

      final String currentTime =
          DateTime.now()
              .toUtc()
              .toIso8601String()
              .split('.')
              .first;

      final Map<String, dynamic> body = {
        "donor": {
          "id": donorId,
        },
        "bloodRequest": {
          "id": bloodRequestId,
        },
        "responseStatus": responseStatus,

        "createdAt": currentTime,
        "updatedAt": currentTime,
        "respondedAt": currentTime,
      };

      // ======================================================
      // DEBUG
      // ======================================================

      debugPrint(
        "==========================================",
      );

      debugPrint(
        "CREATE DONOR EMERGENCY RESPONSE",
      );

      debugPrint(
        "==========================================",
      );

      debugPrint(
        "POST URL: $uri",
      );

      debugPrint(
        "Donor ID: $donorId",
      );

      debugPrint(
        "Blood Request ID: $bloodRequestId",
      );

      debugPrint(
        "Response Status: $responseStatus",
      );

      debugPrint(
        "Authorization Header: PRESENT",
      );

      debugPrint(
        "Request Body: ${jsonEncode(body)}",
      );

      // ======================================================
      // POST REQUEST
      // ======================================================

      final response = await http.post(
        uri,
        headers: headers,
        body: jsonEncode(body),
      );

      // ======================================================
      // RESPONSE DEBUG
      // ======================================================

      debugPrint(
        "Response Status Code: ${response.statusCode}",
      );

      debugPrint(
        "Response Body: ${response.body}",
      );

      // ======================================================
      // SUCCESS
      // ======================================================

      if (response.statusCode == 200 ||
          response.statusCode == 201) {
        final dynamic decoded =
        jsonDecode(response.body);

        if (decoded is! Map<String, dynamic>) {
          throw Exception(
            "Invalid response received from server.",
          );
        }

        return DonorEmergencyResponseModel.fromJson(
          decoded,
        );
      }

      // ======================================================
      // BAD REQUEST
      // ======================================================

      if (response.statusCode == 400) {
        throw Exception(
          _extractErrorMessage(
            response.body,
            "Invalid emergency response.",
          ),
        );
      }

      // ======================================================
      // UNAUTHORIZED
      // ======================================================

      if (response.statusCode == 401) {
        throw Exception(
          "Your login session has expired. Please login again.",
        );
      }

      // ======================================================
      // FORBIDDEN
      // ======================================================

      if (response.statusCode == 403) {
        throw Exception(
          "Access denied. You are not allowed to respond to this request.",
        );
      }

      // ======================================================
      // NOT FOUND
      // ======================================================

      if (response.statusCode == 404) {
        throw Exception(
          "Emergency response API or blood request not found.",
        );
      }

      // ======================================================
      // CONFLICT
      // ======================================================

      if (response.statusCode == 409) {
        throw Exception(
          "You have already responded to this blood request.",
        );
      }

      // ======================================================
      // SERVER ERROR
      // ======================================================

      if (response.statusCode >= 500) {
        throw Exception(
          "Server error while creating emergency response.",
        );
      }

      // ======================================================
      // OTHER ERROR
      // ======================================================

      throw Exception(
        "Failed to create emergency response.\n"
            "Status: ${response.statusCode}\n"
            "${response.body}",
      );
    } on http.ClientException catch (e) {
      debugPrint(
        "HTTP CLIENT EXCEPTION: $e",
      );

      throw Exception(
        "Unable to connect to the server.\n"
            "Please check that Spring Boot is running.",
      );
    } catch (e) {
      debugPrint(
        "CREATE RESPONSE ERROR: $e",
      );

      rethrow;
    }
  }

  // ==========================================================
  // GET RESPONSE BY ID
  // ==========================================================

  Future<DonorEmergencyResponseModel>
  getResponseById(int id) async {
    final headers = await _getHeaders();

    final response = await http.get(
      Uri.parse(
        "$baseUrl$endpoint/$id",
      ),
      headers: headers,
    );

    if (response.statusCode == 200) {
      return DonorEmergencyResponseModel.fromJson(
        jsonDecode(response.body),
      );
    }

    throw Exception(
      "Failed to get emergency response.\n"
          "Status: ${response.statusCode}\n"
          "${response.body}",
    );
  }

  // ==========================================================
  // GET ALL RESPONSES
  // ==========================================================

  Future<List<DonorEmergencyResponseModel>>
  getAllResponses() async {
    final headers = await _getHeaders();

    final response = await http.get(
      Uri.parse(
        "$baseUrl$endpoint",
      ),
      headers: headers,
    );

    if (response.statusCode != 200) {
      throw Exception(
        "Failed to get emergency responses.\n"
            "Status: ${response.statusCode}\n"
            "${response.body}",
      );
    }

    final List<dynamic> data =
    jsonDecode(response.body);

    return data
        .map(
          (json) =>
          DonorEmergencyResponseModel.fromJson(
            json,
          ),
    )
        .toList();
  }

  // ==========================================================
  // GET RESPONSES BY EMERGENCY REQUEST
  // ==========================================================

  Future<List<DonorEmergencyResponseModel>>
  getResponsesByEmergencyRequest(
      int emergencyRequestId,
      ) async {
    final headers = await _getHeaders();

    final response = await http.get(
      Uri.parse(
        "$baseUrl$endpoint/emergency/$emergencyRequestId",
      ),
      headers: headers,
    );

    if (response.statusCode != 200) {
      throw Exception(
        "Failed to get responses for emergency request.\n"
            "Status: ${response.statusCode}\n"
            "${response.body}",
      );
    }

    final List<dynamic> data =
    jsonDecode(response.body);

    return data
        .map(
          (json) =>
          DonorEmergencyResponseModel.fromJson(
            json,
          ),
    )
        .toList();
  }

  // ==========================================================
  // GET RESPONSES BY DONOR
  // ==========================================================

  Future<List<DonorEmergencyResponseModel>>
  getResponsesByDonor(
      int donorId,
      ) async {
    final headers = await _getHeaders();

    final response = await http.get(
      Uri.parse(
        "$baseUrl$endpoint/donor/$donorId",
      ),
      headers: headers,
    );

    if (response.statusCode != 200) {
      throw Exception(
        "Failed to get donor responses.\n"
            "Status: ${response.statusCode}\n"
            "${response.body}",
      );
    }

    final List<dynamic> data =
    jsonDecode(response.body);

    return data
        .map(
          (json) =>
          DonorEmergencyResponseModel.fromJson(
            json,
          ),
    )
        .toList();
  }

  // ==========================================================
  // UPDATE RESPONSE
  // ==========================================================

  Future<DonorEmergencyResponseModel>
  updateResponse({
    required int id,
    String? responseStatus,
    String? respondedAt,
  }) async {
    final headers = await _getHeaders();

    final Map<String, dynamic> body = {};

    if (responseStatus != null) {
      body["responseStatus"] = responseStatus;
    }

    if (respondedAt != null) {
      body["respondedAt"] = respondedAt;
    }

    final response = await http.put(
      Uri.parse(
        "$baseUrl$endpoint/$id",
      ),
      headers: headers,
      body: jsonEncode(body),
    );

    if (response.statusCode == 200) {
      return DonorEmergencyResponseModel.fromJson(
        jsonDecode(response.body),
      );
    }

    throw Exception(
      "Failed to update emergency response.\n"
          "Status: ${response.statusCode}\n"
          "${response.body}",
    );
  }

  // ==========================================================
  // DELETE RESPONSE
  // ==========================================================

  Future<bool> deleteResponse(int id) async {
    final headers = await _getHeaders();

    final response = await http.delete(
      Uri.parse(
        "$baseUrl$endpoint/$id",
      ),
      headers: headers,
    );

    if (response.statusCode == 200 ||
        response.statusCode == 204) {
      return true;
    }

    throw Exception(
      "Failed to delete emergency response.\n"
          "Status: ${response.statusCode}\n"
          "${response.body}",
    );
  }

  // ==========================================================
  // ERROR MESSAGE
  // ==========================================================

  String _extractErrorMessage(
      String responseBody,
      String defaultMessage,
      ) {
    if (responseBody.isEmpty) {
      return defaultMessage;
    }

    try {
      final dynamic decoded =
      jsonDecode(responseBody);

      if (decoded is Map<String, dynamic>) {
        if (decoded["message"] != null) {
          return decoded["message"].toString();
        }

        if (decoded["error"] != null) {
          return decoded["error"].toString();
        }
      }
    } catch (_) {
      // Response was not JSON.
    }

    return responseBody.isNotEmpty
        ? responseBody
        : defaultMessage;
  }
}