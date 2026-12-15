  import 'dart:convert';

  import 'package:flutter/foundation.dart';

  import '../../../core/api/api_client.dart';
  import '../models/emergency_request_model.dart';

  class EmergencyApiService {

    // ==========================================================
    // API CLIENT
    // ==========================================================

    final ApiClient _apiClient =
        ApiClient.instance;


    // ==========================================================
    // GET EMERGENCY REQUESTS
    // ==========================================================

    Future<List<EmergencyRequestModel>>
    getEmergencyRequests() async {

      const endpoint =
          "/api/emergency/requests";


      // ========================================================
      // DEBUG
      // ========================================================

      debugPrint(
        "==========================================",
      );

      debugPrint(
        "GET EMERGENCY REQUESTS",
      );

      debugPrint(
        "Endpoint: $endpoint",
      );

      debugPrint(
        "==========================================",
      );


      // ========================================================
      // API CALL
      // ========================================================

      final response =
      await _apiClient.get(
        endpoint,
        authenticated: true,
      );


      // ========================================================
      // RESPONSE DEBUG
      // ========================================================

      debugPrint(
        "==========================================",
      );

      debugPrint(
        "EMERGENCY REQUESTS RESPONSE",
      );

      debugPrint(
        "Status Code: ${response.statusCode}",
      );

      debugPrint(
        "Response Body: ${response.body}",
      );

      debugPrint(
        "==========================================",
      );


      // ========================================================
      // SUCCESS
      // ========================================================

      if (response.statusCode == 200) {

        final dynamic decoded =
        jsonDecode(response.body);


        if (decoded is! List) {

          throw Exception(
            "Invalid emergency request response format.",
          );
        }


        return decoded
            .map<EmergencyRequestModel>(
              (item) {

            if (item is! Map<String, dynamic>) {

              throw Exception(
                "Invalid emergency request item format.",
              );
            }

            return EmergencyRequestModel.fromJson(
              item,
            );
          },
        )
            .toList();
      }


      // ========================================================
      // UNAUTHORIZED
      // ========================================================

      if (response.statusCode == 401 ||
          response.statusCode == 403) {

        throw Exception(
          "Session expired. Please login again.",
        );
      }


      // ========================================================
      // NOT FOUND
      // ========================================================

      if (response.statusCode == 404) {

        return [];
      }


      // ========================================================
      // SERVER ERROR
      // ========================================================

      throw Exception(
        "Emergency request server is temporarily unavailable.",
      );
    }
  }