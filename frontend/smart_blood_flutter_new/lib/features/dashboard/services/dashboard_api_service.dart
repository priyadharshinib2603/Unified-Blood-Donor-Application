import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/api/api_constants.dart';
import '../model/dashboard_model.dart';

class DashboardApiService {

  // ==========================================================
  // GET DASHBOARD
  // ==========================================================

  Future<DashboardModel> getDashboard() async {

    // --------------------------------------------------------
    // Get saved JWT token
    // --------------------------------------------------------

    final prefs =
    await SharedPreferences.getInstance();

    final token =
    prefs.getString("token");

    // --------------------------------------------------------
    // Validate token
    // --------------------------------------------------------

    if (token == null || token.isEmpty) {
      throw Exception(
        "Authentication token not found. Please login again.",
      );
    }

    // --------------------------------------------------------
    // API Request
    // --------------------------------------------------------

    final response = await http.get(
      Uri.parse(
        ApiConstants.baseUrl +
            ApiConstants.dashboard,
      ),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    // --------------------------------------------------------
    // Debug Information
    // --------------------------------------------------------

    print(
      "Dashboard Status : ${response.statusCode}",
    );

    print(
      "Dashboard Response : ${response.body}",
    );

    // --------------------------------------------------------
    // SUCCESS
    // --------------------------------------------------------

    if (response.statusCode == 200) {

      final Map<String, dynamic> jsonData =
      jsonDecode(response.body);

      return DashboardModel.fromJson(
        jsonData,
      );
    }

    // --------------------------------------------------------
    // UNAUTHORIZED
    // --------------------------------------------------------

    if (response.statusCode == 401) {
      throw Exception(
        "Session expired. Please login again.",
      );
    }

    // --------------------------------------------------------
    // FORBIDDEN
    // --------------------------------------------------------

    if (response.statusCode == 403) {
      throw Exception(
        "You do not have permission to access the Dashboard.",
      );
    }

    // --------------------------------------------------------
    // OTHER ERRORS
    // --------------------------------------------------------

    throw Exception(
      "Unable to load Dashboard "
          "(${response.statusCode})",
    );
  }
}