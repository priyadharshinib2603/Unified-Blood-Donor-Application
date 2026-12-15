import 'dart:convert';

import '../../../core/api/api_client.dart';
import '../models/donor_location_model.dart';
import '../models/hospital_location_model.dart';
class MapApiService {

  // ==========================================
  // API CLIENT
  // ==========================================

  final ApiClient _apiClient = ApiClient.instance;


  // ==========================================
  // GET ALL DONORS
  // ==========================================
  //
  // Backend:
  // GET /donors
  //
  // Used to retrieve donor information
  // for the Hospital Map.
  //
  // Authentication:
  // Required
  //
  // ==========================================

  Future<List<DonorLocationModel>> getAllDonors() async {

    final response = await _apiClient.get(
      "/donors",
      authenticated: true,
    );

    print(
      "========== GET ALL DONORS ==========",
    );

    print(
      "Status Code: ${response.statusCode}",
    );

    print(
      "Response: ${response.body}",
    );

    print(
      "====================================",
    );


    // ==========================================
    // SUCCESS
    // ==========================================

    if (response.statusCode == 200) {

      final List<dynamic> data =
      jsonDecode(response.body);

      return data
          .map(
            (donor) =>
            DonorLocationModel.fromJson(
              donor as Map<String, dynamic>,
            ),
      )
          .toList();
    }


    // ==========================================
    // UNAUTHORIZED / FORBIDDEN
    // ==========================================

    if (response.statusCode == 401 ||
        response.statusCode == 403) {

      throw Exception(
        "You are not authorized to access donor information.",
      );
    }


    // ==========================================
    // OTHER ERRORS
    // ==========================================

    throw Exception(
      "Failed to load donors "
          "(${response.statusCode})",
    );
  }


  // ==========================================
  // GET NEAREST DONORS
  // ==========================================
  //
  // Backend:
  // GET /donors/nearest
  //
  // Parameters:
  // lat
  // lon
  //
  // Results are sorted by distance.
  //
  // ==========================================

  Future<List<DonorLocationModel>> getNearestDonors({
    required double latitude,
    required double longitude,
  }) async {

    final uriEndpoint =
        "/donors/nearest"
        "?lat=${latitude.toString()}"
        "&lon=${longitude.toString()}";


    final response = await _apiClient.get(
      uriEndpoint,
      authenticated: true,
    );


    print(
      "========== NEAREST DONORS ==========",
    );

    print(
      "Latitude: $latitude",
    );

    print(
      "Longitude: $longitude",
    );

    print(
      "Status Code: ${response.statusCode}",
    );

    print(
      "Response: ${response.body}",
    );

    print(
      "====================================",
    );


    // ==========================================
    // SUCCESS
    // ==========================================

    if (response.statusCode == 200) {

      final List<dynamic> data =
      jsonDecode(response.body);

      return data
          .map(
            (donor) =>
            DonorLocationModel.fromDistanceJson(
              donor as Map<String, dynamic>,
            ),
      )
          .toList();
    }


    // ==========================================
    // AUTHENTICATION ERROR
    // ==========================================

    if (response.statusCode == 401 ||
        response.statusCode == 403) {

      throw Exception(
        "You are not authorized to access donor information.",
      );
    }


    throw Exception(
      "Failed to load nearest donors "
          "(${response.statusCode})",
    );
  }


  // ==========================================
  // GET DONORS WITHIN RADIUS
  // ==========================================
  //
  // Backend:
  // GET /donors/radius
  //
  // Parameters:
  // lat
  // lon
  // radius
  //
  // Radius is in kilometers.
  //
  // ==========================================

  Future<List<DonorLocationModel>>
  getDonorsWithinRadius({
    required double latitude,
    required double longitude,
    required double radius,
  }) async {


    final uriEndpoint =
        "/donors/radius"
        "?lat=${latitude.toString()}"
        "&lon=${longitude.toString()}"
        "&radius=${radius.toString()}";


    final response = await _apiClient.get(
      uriEndpoint,
      authenticated: true,
    );


    print(
      "========== DONORS WITHIN RADIUS ==========",
    );

    print(
      "Latitude: $latitude",
    );

    print(
      "Longitude: $longitude",
    );

    print(
      "Radius: $radius km",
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


    // ==========================================
    // SUCCESS
    // ==========================================

    if (response.statusCode == 200) {

      final List<dynamic> data =
      jsonDecode(response.body);

      return data
          .map(
            (donor) =>
            DonorLocationModel.fromDistanceJson(
              donor as Map<String, dynamic>,
            ),
      )
          .toList();
    }


    // ==========================================
    // AUTHENTICATION ERROR
    // ==========================================

    if (response.statusCode == 401 ||
        response.statusCode == 403) {

      throw Exception(
        "You are not authorized to access donor information.",
      );
    }


    throw Exception(
      "Failed to load donors within radius "
          "(${response.statusCode})",
    );
  }


  // ==========================================
  // EMERGENCY DONOR SEARCH
  // ==========================================
  //
  // Backend:
  // GET /donors/emergency
  //
  // Parameters:
  // bloodGroup
  // lat
  // lon
  // radius
  //
  // This will be used by the Hospital Map
  // when the hospital filters donors by:
  //
  // 1. Blood Group
  // 2. Distance
  //
  // ==========================================

  Future<List<DonorLocationModel>>
  getEmergencyDonors({
    required String bloodGroup,
    required double latitude,
    required double longitude,
    required double radius,
  }) async {


    final uriEndpoint =
        "/donors/emergency"
        "?bloodGroup=${Uri.encodeComponent(bloodGroup)}"
        "&lat=${latitude.toString()}"
        "&lon=${longitude.toString()}"
        "&radius=${radius.toString()}";


    final response = await _apiClient.get(
      uriEndpoint,
      authenticated: true,
    );


    print(
      "========== EMERGENCY DONOR SEARCH ==========",
    );

    print(
      "Blood Group: $bloodGroup",
    );

    print(
      "Latitude: $latitude",
    );

    print(
      "Longitude: $longitude",
    );

    print(
      "Radius: $radius km",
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


    // ==========================================
    // SUCCESS
    // ==========================================

    if (response.statusCode == 200) {

      final List<dynamic> data =
      jsonDecode(response.body);

      return data
          .map(
            (donor) =>
            DonorLocationModel.fromDistanceJson(
              donor as Map<String, dynamic>,
            ),
      )
          .toList();
    }


    // ==========================================
    // AUTHENTICATION ERROR
    // ==========================================

    if (response.statusCode == 401 ||
        response.statusCode == 403) {

      throw Exception(
        "You are not authorized to access donor information.",
      );
    }


    throw Exception(
      "Failed to search emergency donors "
          "(${response.statusCode})",
    );
  }
  // ==========================================
  // GET ALL ACTIVE HOSPITALS
  // ==========================================
  //
  // Existing backend API:
  //
  // GET /api/hospitals
  //
  // IMPORTANT:
  // This is an EXISTING working API.
  // We are only consuming it here.
  //
  // Backend already returns active hospitals.
  //
  // ==========================================

  Future<List<HospitalLocationModel>>
  getAllHospitals() async {

    const endpoint = "/api/hospitals";

    print(
      "========== GET ALL ACTIVE HOSPITALS ==========",
    );

    print(
      "Endpoint: $endpoint",
    );

    final response = await _apiClient.get(
      endpoint,
      authenticated: true,
    );

    print(
      "Hospital Status Code: "
          "${response.statusCode}",
    );

    print(
      "Hospital Response: "
          "${response.body}",
    );

    print(
      "==============================================",
    );

    // ==========================================
    // SUCCESS
    // ==========================================

    if (response.statusCode == 200) {

      final dynamic decoded =
      jsonDecode(response.body);

      if (decoded is! List) {
        throw Exception(
          "Invalid hospital response format.",
        );
      }

      return decoded
          .map(
            (hospital) =>
            HospitalLocationModel.fromJson(
              hospital as Map<String, dynamic>,
            ),
      )
          .toList();
    }

    // ==========================================
    // AUTHENTICATION ERROR
    // ==========================================

    if (response.statusCode == 401 ||
        response.statusCode == 403) {

      throw Exception(
        "You are not authorized to access hospitals.",
      );
    }

    // ==========================================
    // ERROR
    // ==========================================

    throw Exception(
      "Failed to load hospitals "
          "(${response.statusCode}): "
          "${response.body}",
    );
  }
}