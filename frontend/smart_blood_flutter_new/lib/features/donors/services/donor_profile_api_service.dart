import 'dart:convert';
import '../models/availability_update_request.dart';
import '../../../core/api/api_client.dart';
import '../models/donor_profile_model.dart';
import '../models/update_donor_profile_request.dart';

class DonorProfileApiService {
  final ApiClient _apiClient = ApiClient.instance;

  /// Get Logged-in Donor Profile
  Future<DonorProfileModel> getProfile() async {
    final response = await _apiClient.get(
      "/donors/profile",
      authenticated: true,
    );

    print("URL: ${response.request?.url}");
    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode == 200) {
      return DonorProfileModel.fromJson(
        jsonDecode(response.body),
      );
    }

    if (response.statusCode == 401) {
      throw Exception("Unauthorized. Please login again.");
    }

    throw Exception(
      "Failed to fetch donor profile (${response.statusCode})\n${response.body}",
    );
  }

  /// Update Logged-in Donor Profile
  Future<DonorProfileModel> updateProfile(
      UpdateDonorProfileRequest request,
      ) async {
    final response = await _apiClient.put(
      "/donors/profile",
      request.toJson(),
      authenticated: true,
    );

    if (response.statusCode == 200) {
      return DonorProfileModel.fromJson(
        jsonDecode(response.body),
      );
    }

    if (response.statusCode == 401) {
      throw Exception("Unauthorized. Please login again.");
    }

    throw Exception(
      "Failed to update donor profile (${response.statusCode})",
    );
  }
  /// Update Donor Availability
  Future<DonorProfileModel> updateAvailability(
      AvailabilityUpdateRequest request,
      ) async {

    final response = await _apiClient.patch(
      "/donors/profile/availability",
      request.toJson(),
      authenticated: true,
    );

    if (response.statusCode == 200) {
      return DonorProfileModel.fromJson(
        jsonDecode(response.body),
      );
    }

    if (response.statusCode == 401) {
      throw Exception("Unauthorized. Please login again.");
    }

    throw Exception(
      "Failed to update availability (${response.statusCode})",
    );
  }
}