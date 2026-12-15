import 'dart:convert';

import '../../../core/api/api_client.dart';
import '../models/hospital_blood_request_model.dart';

class HospitalRequestApiService {
  // ==========================================================
  // SINGLETON
  // ==========================================================

  HospitalRequestApiService._();

  static final HospitalRequestApiService instance =
  HospitalRequestApiService._();

  // ==========================================================
  // GET ALL BLOOD REQUESTS
  // ==========================================================

  Future<List<HospitalBloodRequestModel>>
  getBloodBankRequests() async {
    final response = await ApiClient.instance.get(
      "/api/blood-banks/my-requests",
      authenticated: true,
    );

    _checkResponse(response);

    final dynamic data = jsonDecode(response.body);

    if (data is! List) {
      throw Exception(
        "Invalid blood request response format.",
      );
    }

    return data
        .map(
          (json) => HospitalBloodRequestModel.fromJson(
        Map<String, dynamic>.from(json),
      ),
    )
        .toList();
  }

  // ==========================================================
  // GET PENDING BLOOD REQUESTS
  // ==========================================================

  Future<List<HospitalBloodRequestModel>>
  getPendingBloodBankRequests() async {
    final response = await ApiClient.instance.get(
      "/api/blood-banks/my-requests/pending",
      authenticated: true,
    );

    _checkResponse(response);

    final dynamic data = jsonDecode(response.body);

    if (data is! List) {
      throw Exception(
        "Invalid pending blood request response format.",
      );
    }

    return data
        .map(
          (json) => HospitalBloodRequestModel.fromJson(
        Map<String, dynamic>.from(json),
      ),
    )
        .toList();
  }

  // ==========================================================
  // GET REQUESTS BY STATUS
  // ==========================================================

  Future<List<HospitalBloodRequestModel>>
  getBloodBankRequestsByStatus(
      String status,
      ) async {
    final response = await ApiClient.instance.get(
      "/api/blood-banks/my-requests/status/"
          "${Uri.encodeComponent(status)}",
      authenticated: true,
    );

    _checkResponse(response);

    final dynamic data = jsonDecode(response.body);

    if (data is! List) {
      throw Exception(
        "Invalid blood request status response format.",
      );
    }

    return data
        .map(
          (json) => HospitalBloodRequestModel.fromJson(
        Map<String, dynamic>.from(json),
      ),
    )
        .toList();
  }

  // ==========================================================
  // GET REQUEST BY ID
  // ==========================================================

  Future<HospitalBloodRequestModel>
  getBloodBankRequestById(
      int requestId,
      ) async {
    final response = await ApiClient.instance.get(
      "/api/blood-banks/my-requests/$requestId",
      authenticated: true,
    );

    _checkResponse(response);

    final dynamic data = jsonDecode(response.body);

    if (data is! Map) {
      throw Exception(
        "Invalid blood request details response format.",
      );
    }

    return HospitalBloodRequestModel.fromJson(
      Map<String, dynamic>.from(data),
    );
  }

  // ==========================================================
  // APPROVE BLOOD REQUEST
  // ==========================================================

  Future<HospitalBloodRequestModel> approveRequest(
      int requestId,
      ) async {
    final response = await ApiClient.instance.put(
      "/api/blood-banks/my-requests/$requestId/approve",
      {},
      authenticated: true,
    );

    _checkResponse(response);

    final dynamic data = jsonDecode(response.body);

    if (data is! Map) {
      throw Exception(
        "Invalid approve request response format.",
      );
    }

    return HospitalBloodRequestModel.fromJson(
      Map<String, dynamic>.from(data),
    );
  }

  // ==========================================================
  // REJECT BLOOD REQUEST
  // ==========================================================

  Future<HospitalBloodRequestModel> rejectRequest(
      int requestId,
      ) async {
    final response = await ApiClient.instance.put(
      "/api/blood-banks/my-requests/$requestId/reject",
      {},
      authenticated: true,
    );

    _checkResponse(response);

    final dynamic data = jsonDecode(response.body);

    if (data is! Map) {
      throw Exception(
        "Invalid reject request response format.",
      );
    }

    return HospitalBloodRequestModel.fromJson(
      Map<String, dynamic>.from(data),
    );
  }

  // ==========================================================
  // ALIASES
  // ==========================================================

  Future<List<HospitalBloodRequestModel>>
  getMyRequests() async {
    return getBloodBankRequests();
  }

  Future<List<HospitalBloodRequestModel>>
  getPendingRequests() async {
    return getPendingBloodBankRequests();
  }

  Future<List<HospitalBloodRequestModel>>
  getRequestsByStatus(
      String status,
      ) async {
    return getBloodBankRequestsByStatus(status);
  }

  // ==========================================================
  // RESPONSE CHECK
  // ==========================================================

  void _checkResponse(dynamic response) {
    if (response.statusCode >= 200 &&
        response.statusCode < 300) {
      return;
    }

    String message =
        "Request failed with status code "
        "${response.statusCode}.";

    try {
      final dynamic data =
      jsonDecode(response.body);

      if (data is Map) {
        if (data["message"] != null) {
          message = data["message"].toString();
        } else if (data["error"] != null) {
          message = data["error"].toString();
        } else if (data["detail"] != null) {
          message = data["detail"].toString();
        }
      }
    } catch (_) {
      // Keep default error message.
    }

    throw Exception(message);
  }
}