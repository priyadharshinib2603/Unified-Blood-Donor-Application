import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../../../core/api/api_client.dart';
import '../models/notification_model.dart';

class NotificationApiService {

  // ==========================================
  // API CLIENT
  // ==========================================

  final ApiClient _apiClient =
      ApiClient.instance;

// ==========================================
// GET ALL DONOR NOTIFICATIONS
// ==========================================

  Future<List<NotificationModel>>
  getDonorNotifications(
      int donorId,
      ) async {

    final endpoint =
        "/api/notifications/recipient/"
        "DONOR/$donorId";

    debugPrint(
      "==========================================",
    );

    debugPrint(
      "GET DONOR NOTIFICATIONS",
    );

    debugPrint(
      "Donor ID: $donorId",
    );

    debugPrint(
      "Endpoint: $endpoint",
    );

    debugPrint(
      "==========================================",
    );

    final response =
    await _apiClient.get(
      endpoint,
      authenticated: true,
    );

    debugPrint(
      "DONOR NOTIFICATION STATUS: "
          "${response.statusCode}",
    );

    debugPrint(
      "DONOR NOTIFICATION BODY: "
          "${response.body}",
    );

    if (response.statusCode == 200) {

      final dynamic decoded =
      jsonDecode(response.body);

      if (decoded is! List) {
        throw Exception(
          "Invalid donor notification response format.",
        );
      }

      return decoded
          .map(
            (json) =>
            NotificationModel.fromJson(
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
      return [];
    }

    throw Exception(
      "Failed to load donor notifications "
          "(${response.statusCode}): "
          "${response.body}",
    );
  }
  // ==========================================
  // GET ALL HOSPITAL NOTIFICATIONS
  //
  // Notifications remain visible even after
  // they are marked as read.
  // ==========================================

  Future<List<NotificationModel>>
  getHospitalNotifications(
      int hospitalId,
      ) async {

    final endpoint =
        "/api/notifications/recipient/"
        "HOSPITAL/$hospitalId";

    debugPrint(
      "==========================================",
    );

    debugPrint(
      "GET HOSPITAL NOTIFICATIONS",
    );

    debugPrint(
      "Hospital ID: $hospitalId",
    );

    debugPrint(
      "Endpoint: $endpoint",
    );

    debugPrint(
      "==========================================",
    );


    final response =
    await _apiClient.get(
      endpoint,
      authenticated: true,
    );


    debugPrint(
      "==========================================",
    );

    debugPrint(
      "NOTIFICATION API RESPONSE",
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


    // ==========================================
    // SUCCESS
    // ==========================================

    if (response.statusCode == 200) {

      final dynamic decoded =
      jsonDecode(response.body);

      if (decoded is! List) {
        throw Exception(
          "Invalid notification response format.",
        );
      }

      return decoded
          .map(
            (json) =>
            NotificationModel.fromJson(
              json as Map<String, dynamic>,
            ),
      )
          .toList();
    }


    // ==========================================
    // UNAUTHORIZED
    // ==========================================

    if (response.statusCode == 401 ||
        response.statusCode == 403) {

      throw Exception(
        "Session expired. Please login again.",
      );
    }


    // ==========================================
    // NOT FOUND
    // ==========================================

    if (response.statusCode == 404) {

      return [];
    }


    // ==========================================
    // ERROR
    // ==========================================

    throw Exception(
      "Failed to load notifications "
          "(${response.statusCode}): "
          "${response.body}",
    );
  }


  // ==========================================
  // MARK NOTIFICATION AS READ
  //
  // IMPORTANT:
  // This DOES NOT delete the notification.
  // It only changes isRead to true.
  // ==========================================

  Future<NotificationModel>
  markAsRead(
      int notificationId,
      ) async {

    final endpoint =
        "/api/notifications/read/"
        "$notificationId";

    debugPrint(
      "==========================================",
    );

    debugPrint(
      "MARK NOTIFICATION AS READ",
    );

    debugPrint(
      "Notification ID: $notificationId",
    );

    debugPrint(
      "Endpoint: $endpoint",
    );

    debugPrint(
      "==========================================",
    );


    final response =
    await _apiClient.put(
      endpoint,
      {},
      authenticated: true,
    );


    debugPrint(
      "Mark Read Status: "
          "${response.statusCode}",
    );


    // ==========================================
    // SUCCESS
    // ==========================================

    if (response.statusCode == 200) {

      return NotificationModel.fromJson(
        jsonDecode(response.body),
      );
    }


    // ==========================================
    // UNAUTHORIZED
    // ==========================================

    if (response.statusCode == 401 ||
        response.statusCode == 403) {

      throw Exception(
        "Session expired. Please login again.",
      );
    }


    // ==========================================
    // ERROR
    // ==========================================

    throw Exception(
      "Failed to mark notification as read "
          "(${response.statusCode}): "
          "${response.body}",
    );
  }
  // ==========================================
// GET ALL BLOOD BANK NOTIFICATIONS
// ==========================================

  Future<List<NotificationModel>>
  getBloodBankNotifications(
      int bloodBankId,
      ) async {

    final endpoint =
        "/api/notifications/recipient/"
        "BLOOD_BANK/$bloodBankId";

    debugPrint(
      "==========================================",
    );

    debugPrint(
      "GET BLOOD BANK NOTIFICATIONS",
    );

    debugPrint(
      "Blood Bank ID: $bloodBankId",
    );

    debugPrint(
      "Endpoint: $endpoint",
    );

    debugPrint(
      "==========================================",
    );

    final response =
    await _apiClient.get(
      endpoint,
      authenticated: true,
    );

    debugPrint(
      "BLOOD BANK NOTIFICATION STATUS: "
          "${response.statusCode}",
    );

    debugPrint(
      "BLOOD BANK NOTIFICATION BODY: "
          "${response.body}",
    );

    // ==========================================
    // SUCCESS
    // ==========================================

    if (response.statusCode == 200) {

      final dynamic decoded =
      jsonDecode(response.body);

      if (decoded is! List) {
        throw Exception(
          "Invalid blood bank notification response format.",
        );
      }

      return decoded
          .map(
            (json) =>
            NotificationModel.fromJson(
              json as Map<String, dynamic>,
            ),
      )
          .toList();
    }

    // ==========================================
    // UNAUTHORIZED
    // ==========================================

    if (response.statusCode == 401 ||
        response.statusCode == 403) {

      throw Exception(
        "Session expired. Please login again.",
      );
    }

    // ==========================================
    // NOT FOUND
    // ==========================================

    if (response.statusCode == 404) {
      return [];
    }

    // ==========================================
    // ERROR
    // ==========================================

    throw Exception(
      "Failed to load blood bank notifications "
          "(${response.statusCode}): "
          "${response.body}",
    );
  }

}