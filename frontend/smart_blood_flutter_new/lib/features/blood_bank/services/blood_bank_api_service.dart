import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../models/blood_bank_model.dart';
import '../models/blood_bank_register_request.dart';

class BloodBankApiService {
  // ==========================================================
  // BASE URL
  // ==========================================================
  //
  // Physical Android device:
  //
  // adb reverse tcp:8081 tcp:8081
  //
  // This allows:
  //
  // http://localhost:8081
  //
  // to reach the Spring Boot backend running on the computer.
  //
  // ==========================================================

  static const String baseUrl = "http://localhost:8081";

  // ==========================================================
  // COMMON AUTHENTICATED HEADERS
  // ==========================================================

  Map<String, String> _authHeaders(String token) {
    return {
      "Content-Type": "application/json",
      "Accept": "application/json",
      "Authorization": "Bearer $token",
    };
  }

  // ==========================================================
  // REGISTER BLOOD BANK
  // ==========================================================

  Future<Map<String, dynamic>> registerBloodBank(
      BloodBankRegisterRequest request,
      ) async {
    final uri = Uri.parse(
      "$baseUrl/api/blood-banks",
    );

    try {
      debugPrint(
        "==========================================",
      );
      debugPrint(
        "       BLOOD BANK REGISTRATION",
      );
      debugPrint(
        "==========================================",
      );

      debugPrint("POST: $uri");

      debugPrint(
        "Request: ${jsonEncode(request.toJson())}",
      );

      final response = await http.post(
        uri,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode(
          request.toJson(),
        ),
      );

      debugPrint(
        "Status Code: ${response.statusCode}",
      );

      debugPrint(
        "Response: ${response.body}",
      );

      debugPrint(
        "==========================================",
      );

      // ======================================================
      // SUCCESS
      // ======================================================

      if (response.statusCode == 200 ||
          response.statusCode == 201) {
        if (response.body.trim().isEmpty) {
          return {
            "success": true,
            "message":
            "Blood Bank registered successfully.",
          };
        }

        try {
          final dynamic decoded =
          jsonDecode(response.body);

          if (decoded is Map<String, dynamic>) {
            return decoded;
          }

          return {
            "success": true,
            "message":
            "Blood Bank registered successfully.",
          };
        } catch (_) {
          return {
            "success": true,
            "message":
            "Blood Bank registered successfully.",
          };
        }
      }

      // ======================================================
      // BAD REQUEST
      // ======================================================

      if (response.statusCode == 400) {
        throw Exception(
          _extractErrorMessage(
            response.body,
            "Invalid Blood Bank registration details.",
          ),
        );
      }

      // ======================================================
      // UNAUTHORIZED
      // ======================================================

      if (response.statusCode == 401) {
        throw Exception(
          _extractErrorMessage(
            response.body,
            "Authentication failed.",
          ),
        );
      }

      // ======================================================
      // FORBIDDEN
      // ======================================================

      if (response.statusCode == 403) {
        throw Exception(
          _extractErrorMessage(
            response.body,
            "You are not authorized to perform this action.",
          ),
        );
      }

      // ======================================================
      // CONFLICT
      // ======================================================

      if (response.statusCode == 409) {
        throw Exception(
          _extractErrorMessage(
            response.body,
            "Blood Bank already exists.",
          ),
        );
      }

      // ======================================================
      // OTHER ERRORS
      // ======================================================

      throw Exception(
        _extractErrorMessage(
          response.body,
          "Failed to register Blood Bank "
              "(${response.statusCode}).",
        ),
      );
    } catch (e) {
      debugPrint(
        "==========================================",
      );

      debugPrint(
        "   BLOOD BANK REGISTRATION FAILED",
      );

      debugPrint(
        "==========================================",
      );

      debugPrint(
        e.toString(),
      );

      debugPrint(
        "==========================================",
      );

      rethrow;
    }
  }

  // ==========================================================
  // EXTRACT BACKEND ERROR MESSAGE
  // ==========================================================

  String _extractErrorMessage(
      String responseBody,
      String defaultMessage,
      ) {
    if (responseBody.trim().isEmpty) {
      return defaultMessage;
    }

    try {
      final dynamic decoded =
      jsonDecode(responseBody);

      if (decoded is Map<String, dynamic>) {
        // ----------------------------------------------------
        // message
        // ----------------------------------------------------

        final dynamic message =
        decoded["message"];

        if (message != null &&
            message.toString().trim().isNotEmpty) {
          return message.toString();
        }

        // ----------------------------------------------------
        // error
        // ----------------------------------------------------

        final dynamic error =
        decoded["error"];

        if (error != null &&
            error.toString().trim().isNotEmpty) {
          return error.toString();
        }

        // ----------------------------------------------------
        // detail
        // ----------------------------------------------------

        final dynamic detail =
        decoded["detail"];

        if (detail != null &&
            detail.toString().trim().isNotEmpty) {
          return detail.toString();
        }

        // ----------------------------------------------------
        // errors
        // ----------------------------------------------------

        final dynamic errors =
        decoded["errors"];

        if (errors is Map) {
          final String messages =
          errors.entries
              .map(
                (entry) =>
            "${entry.key}: ${entry.value}",
          )
              .join("\n");

          if (messages.trim().isNotEmpty) {
            return messages;
          }
        }
      }
    } catch (_) {
      // Response is not JSON.
    }

    return responseBody.trim().isNotEmpty
        ? responseBody.trim()
        : defaultMessage;
  }

  // ==========================================================
  // GET ALL BLOOD BANKS
  // ==========================================================

  Future<List<BloodBankModel>> getAllBloodBanks(
      String token,
      ) async {
    final uri = Uri.parse(
      "$baseUrl/api/blood-banks",
    );

    try {
      debugPrint(
        "==========================================",
      );

      debugPrint(
        "          GET ALL BLOOD BANKS",
      );

      debugPrint(
        "==========================================",
      );

      debugPrint("GET: $uri");

      final response = await http.get(
        uri,
        headers: _authHeaders(token),
      );

      debugPrint(
        "Status Code: ${response.statusCode}",
      );

      debugPrint(
        "Response: ${response.body}",
      );

      if (response.statusCode == 200) {
        final dynamic decoded =
        jsonDecode(response.body);

        if (decoded is! List) {
          throw Exception(
            "Invalid Blood Bank response format.",
          );
        }

        return decoded.map<BloodBankModel>((bank) {
          if (bank is! Map<String, dynamic>) {
            throw Exception(
              "Invalid Blood Bank data received.",
            );
          }

          return BloodBankModel.fromJson(
            bank,
          );
        }).toList();
      }

      throw Exception(
        _extractErrorMessage(
          response.body,
          "Failed to load Blood Banks "
              "(${response.statusCode}).",
        ),
      );
    } catch (e) {
      debugPrint(
        "Failed to load Blood Banks: $e",
      );

      rethrow;
    }
  }

  // ==========================================================
  // GET MY BLOOD BANK PROFILE
  // ==========================================================
  //
  // Backend:
  //
  // GET /api/blood-banks/my-profile
  //
  // Returns:
  //
  // BloodBankProfileResponse
  //
  // Important fields:
  //
  // id
  // bloodBankName
  // bloodBankType
  // licenseNumber
  // email
  // phoneNumber
  // address
  // city
  // district
  // state
  // pincode
  //
  // ==========================================================

  Future<BloodBankModel> getMyBloodBankProfile(
      String token,
      ) async {
    final uri = Uri.parse(
      "$baseUrl/api/blood-banks/my-profile",
    );

    try {
      debugPrint(
        "==========================================",
      );

      debugPrint(
        "       GET MY BLOOD BANK PROFILE",
      );

      debugPrint(
        "==========================================",
      );

      debugPrint("GET: $uri");

      final response = await http.get(
        uri,
        headers: _authHeaders(token),
      );

      debugPrint(
        "Status Code: ${response.statusCode}",
      );

      debugPrint(
        "Response: ${response.body}",
      );

      debugPrint(
        "==========================================",
      );

      // ======================================================
      // SUCCESS
      // ======================================================

      if (response.statusCode == 200) {
        if (response.body.trim().isEmpty) {
          throw Exception(
            "Blood Bank profile response is empty.",
          );
        }

        final dynamic decoded =
        jsonDecode(response.body);

        if (decoded is! Map<String, dynamic>) {
          throw Exception(
            "Invalid Blood Bank profile response.",
          );
        }

        // ----------------------------------------------------
        // Validate ID
        // ----------------------------------------------------

        final dynamic id =
        decoded["id"];

        if (id == null) {
          throw Exception(
            "Blood Bank ID was not found.",
          );
        }

        // ----------------------------------------------------
        // Validate Blood Bank Name
        // ----------------------------------------------------

        final dynamic bloodBankName =
        decoded["bloodBankName"];

        if (bloodBankName == null ||
            bloodBankName
                .toString()
                .trim()
                .isEmpty) {
          debugPrint(
            "Warning: Blood Bank name was not returned.",
          );
        }

        // ----------------------------------------------------
        // Convert response to model
        // ----------------------------------------------------

        return BloodBankModel.fromJson(
          decoded,
        );
      }

      // ======================================================
      // UNAUTHORIZED
      // ======================================================

      if (response.statusCode == 401) {
        throw Exception(
          _extractErrorMessage(
            response.body,
            "Authentication failed. Please login again.",
          ),
        );
      }

      // ======================================================
      // FORBIDDEN
      // ======================================================

      if (response.statusCode == 403) {
        throw Exception(
          _extractErrorMessage(
            response.body,
            "You are not authorized to access this Blood Bank profile.",
          ),
        );
      }

      // ======================================================
      // NOT FOUND
      // ======================================================

      if (response.statusCode == 404) {
        throw Exception(
          _extractErrorMessage(
            response.body,
            "Blood Bank profile not found.",
          ),
        );
      }

      // ======================================================
      // OTHER ERRORS
      // ======================================================

      throw Exception(
        _extractErrorMessage(
          response.body,
          "Failed to load Blood Bank profile "
              "(${response.statusCode}).",
        ),
      );
    } catch (e) {
      debugPrint(
        "==========================================",
      );

      debugPrint(
        "   GET BLOOD BANK PROFILE FAILED",
      );

      debugPrint(
        "==========================================",
      );

      debugPrint(
        e.toString(),
      );

      debugPrint(
        "==========================================",
      );

      rethrow;
    }
  }

  // ==========================================================
  // GET MY BLOOD BANK ID
  // ==========================================================
  //
  // This method is kept for compatibility with any existing
  // screens/services that still need only the ID.
  //
  // Internally it uses getMyBloodBankProfile().
  //
  // ==========================================================

  Future<int> getMyBloodBankId(
      String token,
      ) async {
    final BloodBankModel profile =
    await getMyBloodBankProfile(token);

    final dynamic id =
        profile.id;

    if (id == null) {
      throw Exception(
        "Blood Bank ID was not found.",
      );
    }

    if (id is int) {
      return id;
    }

    if (id is num) {
      return id.toInt();
    }

    final int? parsedId =
    int.tryParse(
      id.toString(),
    );

    if (parsedId == null) {
      throw Exception(
        "Invalid Blood Bank ID received.",
      );
    }

    return parsedId;
  }
}