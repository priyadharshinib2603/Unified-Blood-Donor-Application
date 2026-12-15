import '../../../core/api/api_client.dart';

class AdminApiService {
  AdminApiService._();

  static final AdminApiService instance =
  AdminApiService._();

  // ==========================================
  // API CLIENT
  // ==========================================

  final ApiClient _apiClient =
      ApiClient.instance;

  // ==========================================
  // ADMIN DASHBOARD
  // ==========================================

  Future<dynamic> getDashboard() async {
    final response = await _apiClient.get(
      '/api/admin/dashboard',
      authenticated: true,
    );

    return response;
  }

  // ==========================================
  // ADMIN DONOR MANAGEMENT
  // ==========================================

  // ==========================================
  // GET ALL / SEARCH / FILTER DONORS
  // ==========================================

  Future<dynamic> getDonors({
    String? search,
    String? bloodGroup,
    bool? eligible,
    bool? available,
    bool? active,
    int page = 0,
    int size = 10,
  }) async {
    final queryParameters = <String, String>{
      'page': page.toString(),
      'size': size.toString(),
    };

    if (search != null && search.trim().isNotEmpty) {
      queryParameters['search'] = search.trim();
    }

    if (bloodGroup != null) {
      queryParameters['bloodGroup'] = bloodGroup;
    }

    if (eligible != null) {
      queryParameters['eligible'] =
          eligible.toString();
    }

    if (available != null) {
      queryParameters['available'] =
          available.toString();
    }

    if (active != null) {
      queryParameters['active'] =
          active.toString();
    }

    final response = await _apiClient.get(
      '/api/admin/donors',
      authenticated: true,
      queryParameters: queryParameters,
    );

    return response;
  }

  // ==========================================
  // GET DONOR BY ID
  // ==========================================

  Future<dynamic> getDonorById(
      int donorId,
      ) async {
    final response = await _apiClient.get(
      '/api/admin/donors/$donorId',
      authenticated: true,
    );

    return response;
  }

  // ==========================================
  // UPDATE DONOR
  // ==========================================

  Future<dynamic> updateDonor(
      int donorId,
      Map<String, dynamic> data,
      ) async {
    final response = await _apiClient.put(
      '/api/admin/donors/$donorId',
      data,
      authenticated: true,
    );

    return response;
  }

  // ==========================================
  // UPDATE ACCOUNT STATUS
  // ==========================================

  Future<dynamic> updateDonorAccountStatus(
      int donorId,
      bool enabled,
      ) async {
    final response = await _apiClient.patch(
      '/api/admin/donors/$donorId',
      {
        'enabled': enabled,
      },
      authenticated: true,
    );

    return response;
  }

  // ==========================================
  // UPDATE DONOR ACTIVE STATUS
  // ==========================================

  Future<dynamic> updateDonorActiveStatus(
      int donorId,
      bool active,
      ) async {
    final response = await _apiClient.patch(
      '/api/admin/donors/$donorId/active',
      {
        'active': active,
      },
      authenticated: true,
    );

    return response;
  }

  // ==========================================
  // UPDATE DONOR AI STATUS
  // ==========================================

  Future<dynamic> updateDonorAiStatus(
      int donorId,
      bool aiEnabled,
      ) async {
    final response = await _apiClient.patch(
      '/api/admin/donors/$donorId/ai',
      {
        'aiEnabled': aiEnabled,
      },
      authenticated: true,
    );

    return response;
  }
}