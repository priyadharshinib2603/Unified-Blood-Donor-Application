import 'dart:convert';

import '../../../core/api/api_client.dart';

import '../models/admin_hospital_list_response.dart';
import '../models/admin_hospital_model.dart';
class AdminHospitalApiService {
  AdminHospitalApiService._();

  static final AdminHospitalApiService instance =
  AdminHospitalApiService._();

  // ==========================================================
  // API CLIENT
  // ==========================================================

  final ApiClient _apiClient = ApiClient.instance;

  // ==========================================================
  // GET ALL HOSPITALS
  // SEARCH / FILTER / PAGINATION
  // ==========================================================
  Future<AdminHospitalListResponse> getHospitals({
    String? search,
    String? hospitalType,
    String? hospitalStatus,
    String? verificationStatus,
    bool? active,
    int page = 0,
    int size = 10,
  }) async {

    final queryParameters = <String, String>{
      'page': page.toString(),
      'size': size.toString(),
    };

    // ==========================================================
    // SEARCH
    // ==========================================================

    if (search != null &&
        search.trim().isNotEmpty) {

      queryParameters['search'] =
          search.trim();
    }

    // ==========================================================
    // HOSPITAL TYPE
    // ==========================================================

    if (hospitalType != null &&
        hospitalType.trim().isNotEmpty) {

      queryParameters['hospitalType'] =
          hospitalType;
    }

    // ==========================================================
    // HOSPITAL STATUS
    // ==========================================================

    if (hospitalStatus != null &&
        hospitalStatus.trim().isNotEmpty) {

      queryParameters['hospitalStatus'] =
          hospitalStatus;
    }

    // ==========================================================
    // VERIFICATION STATUS
    // ==========================================================

    if (verificationStatus != null &&
        verificationStatus.trim().isNotEmpty) {

      queryParameters['verificationStatus'] =
          verificationStatus;
    }

    // ==========================================================
    // ACTIVE
    // ==========================================================

    if (active != null) {

      queryParameters['active'] =
          active.toString();
    }

    // ==========================================================
    // API REQUEST
    // ==========================================================

    final response = await _apiClient.get(
      '/api/admin/hospitals',
      authenticated: true,
      queryParameters: queryParameters,
    );

    // ==========================================================
    // DEBUG LOG
    // ==========================================================

    print('');
    print('==========================================');
    print('ADMIN HOSPITAL API');
    print('STATUS: ${response.statusCode}');
    print('BODY: ${response.body}');
    print('==========================================');
    print('');

    // ==========================================================
    // SUCCESS
    // ==========================================================

    if (response.statusCode == 200) {

      final Map<String, dynamic> json =
      jsonDecode(response.body)
      as Map<String, dynamic>;

      final result =
      AdminHospitalListResponse.fromJson(json);

      print(
        'Parsed hospitals: ${result.hospitals.length}',
      );

      print(
        'Total hospitals: ${result.totalHospitals}',
      );

      return result;
    }

    // ==========================================================
    // AUTH ERROR
    // ==========================================================

    if (response.statusCode == 401 ||
        response.statusCode == 403) {

      throw Exception(
        'Session expired. Please login again.',
      );
    }

    // ==========================================================
    // OTHER ERROR
    // ==========================================================

    throw Exception(
      'Failed to load hospitals '
          '(${response.statusCode})',
    );
  }

  // ==========================================================
  // GET SINGLE HOSPITAL
  // ==========================================================

  Future<dynamic> getHospital(
      int hospitalId,
      ) async {
    final response = await _apiClient.get(
      '/api/admin/hospitals/$hospitalId',
      authenticated: true,
    );

    return response;
  }

  // ==========================================================
  // UPDATE HOSPITAL
  // ==========================================================

  Future<dynamic> updateHospital(
      int hospitalId,
      Map<String, dynamic> data,
      ) async {
    final response = await _apiClient.put(
      '/api/admin/hospitals/$hospitalId',
      data,
      authenticated: true,
    );

    return response;
  }

  // ==========================================================
  // ACTIVATE / DEACTIVATE HOSPITAL
  // ==========================================================

  Future<dynamic> updateActiveStatus(
      int hospitalId,
      bool active,
      ) async {
    final response = await _apiClient.patch(
      '/api/admin/hospitals/$hospitalId/active',
      {
        'active': active,
      },
      authenticated: true,
    );

    return response;
  }
}