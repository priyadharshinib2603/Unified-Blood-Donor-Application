import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../core/api/api_client.dart';

class AdminBloodRequestApiService {
  AdminBloodRequestApiService._();

  static final AdminBloodRequestApiService instance =
  AdminBloodRequestApiService._();

  final ApiClient _apiClient = ApiClient.instance;


  // ==========================================================
  // PARSE API RESPONSE
  // ==========================================================

  dynamic _parseResponse(dynamic response) {

    // ----------------------------------------------------------
    // ApiClient already returned decoded JSON
    // ----------------------------------------------------------

    if (response is Map<String, dynamic>) {
      return response;
    }

    if (response is List) {
      return response;
    }


    // ----------------------------------------------------------
    // ApiClient returned raw HTTP Response
    // ----------------------------------------------------------

    if (response is http.Response) {

      if (response.body.isEmpty) {
        return <String, dynamic>{};
      }

      final decoded =
      jsonDecode(response.body);

      return decoded;
    }


    // ----------------------------------------------------------
    // Unexpected response
    // ----------------------------------------------------------

    throw Exception(
      'Invalid blood request API response format.',
    );
  }


  // ==========================================================
  // GET ALL BLOOD REQUESTS
  // ==========================================================

  Future<dynamic> getBloodRequests({
    String? search,
    String? bloodGroup,
    String? status,
    bool? active,
    int page = 0,
    int size = 10,
  }) async {

    final queryParameters =
    <String, String>{
      'page': page.toString(),
      'size': size.toString(),
    };


    if (search != null &&
        search.trim().isNotEmpty) {

      queryParameters['search'] =
          search.trim();
    }


    if (bloodGroup != null &&
        bloodGroup.trim().isNotEmpty) {

      queryParameters['bloodGroup'] =
          bloodGroup;
    }


    if (status != null &&
        status.trim().isNotEmpty) {

      queryParameters['status'] =
          status;
    }


    if (active != null) {
      queryParameters['active'] =
          active.toString();
    }


    final response =
    await _apiClient.get(
      '/api/admin/blood-requests',

      authenticated: true,

      queryParameters:
      queryParameters,
    );


    return _parseResponse(response);
  }


  // ==========================================================
  // FILTER BY DATE + STATUS
  // ==========================================================

  Future<dynamic> filterBloodRequests({
    String? fromDate,
    String? toDate,
    String? status,
    int page = 0,
    int size = 10,
  }) async {

    final queryParameters =
    <String, String>{
      'page': page.toString(),
      'size': size.toString(),
    };


    if (fromDate != null &&
        fromDate.trim().isNotEmpty) {

      queryParameters['fromDate'] =
          fromDate;
    }


    if (toDate != null &&
        toDate.trim().isNotEmpty) {

      queryParameters['toDate'] =
          toDate;
    }


    if (status != null &&
        status.trim().isNotEmpty) {

      queryParameters['status'] =
          status;
    }


    final response =
    await _apiClient.get(
      '/api/admin/blood-requests/filter',

      authenticated: true,

      queryParameters:
      queryParameters,
    );


    return _parseResponse(response);
  }


  // ==========================================================
  // GET DASHBOARD STATISTICS
  // ==========================================================

  Future<dynamic> getDashboardStatistics() async {

    final response =
    await _apiClient.get(
      '/api/admin/blood-requests/dashboard',

      authenticated: true,
    );


    return _parseResponse(response);
  }


  // ==========================================================
  // GET SINGLE BLOOD REQUEST
  // ==========================================================

  Future<dynamic> getBloodRequest(
      int requestId) async {

    final response =
    await _apiClient.get(
      '/api/admin/blood-requests/$requestId',

      authenticated: true,
    );


    return _parseResponse(response);
  }


  // ==========================================================
  // UPDATE REQUEST STATUS
  // ==========================================================

  Future<dynamic> updateRequestStatus(
      int requestId,
      String status,
      ) async {

    final response =
    await _apiClient.put(
      '/api/admin/blood-requests/$requestId/status',

      {
        'status': status,
      },

      authenticated: true,
    );


    return _parseResponse(response);
  }

  // ==========================================================
  // ACTIVATE / DEACTIVATE BLOOD REQUEST
  // ==========================================================

  Future<dynamic> updateActiveStatus(
      int requestId,
      bool active,
      ) async {

    final response =
    await _apiClient.patch(
      '/api/admin/blood-requests/$requestId/active',

      {
        'active': active,
      },

      authenticated: true,
    );


    return _parseResponse(response);
  }
}