import '../../../core/api/api_client.dart';

class AdminBloodBankApiService {
  AdminBloodBankApiService._();

  static final AdminBloodBankApiService instance =
  AdminBloodBankApiService._();

  // ==========================================================
  // API CLIENT
  // ==========================================================

  final ApiClient _apiClient = ApiClient.instance;

  // ==========================================================
  // GET ALL BLOOD BANKS
  // SEARCH + FILTER + PAGINATION
  // ==========================================================

  Future<dynamic> getBloodBanks({
    String? search,
    String? bloodBankType,
    String? bloodBankStatus,
    String? verificationStatus,
    bool? active,
    int page = 0,
    int size = 10,
  }) async {
    final queryParameters = <String, String>{
      'page': page.toString(),
      'size': size.toString(),
    };

    // --------------------------------------------------------
    // SEARCH
    // --------------------------------------------------------

    if (search != null &&
        search.trim().isNotEmpty) {
      queryParameters['search'] = search.trim();
    }

    // --------------------------------------------------------
    // BLOOD BANK TYPE
    // --------------------------------------------------------

    if (bloodBankType != null &&
        bloodBankType.trim().isNotEmpty) {
      queryParameters['bloodBankType'] =
          bloodBankType;
    }

    // --------------------------------------------------------
    // BLOOD BANK STATUS
    // --------------------------------------------------------

    if (bloodBankStatus != null &&
        bloodBankStatus.trim().isNotEmpty) {
      queryParameters['bloodBankStatus'] =
          bloodBankStatus;
    }

    // --------------------------------------------------------
    // VERIFICATION STATUS
    // --------------------------------------------------------

    if (verificationStatus != null &&
        verificationStatus.trim().isNotEmpty) {
      queryParameters['verificationStatus'] =
          verificationStatus;
    }

    // --------------------------------------------------------
    // ACTIVE
    // --------------------------------------------------------

    if (active != null) {
      queryParameters['active'] =
          active.toString();
    }

    // --------------------------------------------------------
    // API REQUEST
    // --------------------------------------------------------

    final response = await _apiClient.get(
      '/api/admin/blood-banks',
      authenticated: true,
      queryParameters: queryParameters,
    );

    return response;
  }

  // ==========================================================
  // GET SINGLE BLOOD BANK
  // ==========================================================

  Future<dynamic> getBloodBankById(
      int bloodBankId,
      ) async {
    final response = await _apiClient.get(
      '/api/admin/blood-banks/$bloodBankId',
      authenticated: true,
    );

    return response;
  }

  // ==========================================================
  // UPDATE BLOOD BANK
  // ==========================================================

  Future<dynamic> updateBloodBank(
      int bloodBankId,
      Map<String, dynamic> data,
      ) async {
    final response = await _apiClient.put(
      '/api/admin/blood-banks/$bloodBankId',
      data,
      authenticated: true,
    );

    return response;
  }

  // ==========================================================
  // ACTIVATE / DEACTIVATE BLOOD BANK
  // ==========================================================

  Future<dynamic> updateBloodBankActiveStatus(
      int bloodBankId,
      bool active,
      ) async {
    final response = await _apiClient.patch(
      '/api/admin/blood-banks/$bloodBankId/active',
      {
        'active': active,
      },
      authenticated: true,
    );

    return response;
  }
  // ==========================================================
  // GET INVENTORY OF PARTICULAR BLOOD BANK
  //
  // Uses existing Blood Inventory API.
  // Existing APIs are NOT modified.
  // ==========================================================

  Future<dynamic> getBloodBankInventory(
      int bloodBankId,
      ) async {

    final response = await _apiClient.get(
      '/blood-inventory/blood-bank/$bloodBankId/inventory',
      authenticated: true,
    );

    return response;
  }
}