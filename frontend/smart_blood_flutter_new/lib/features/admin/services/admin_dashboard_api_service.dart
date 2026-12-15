import 'dart:convert';

import '../models/admin_dashboard_model.dart';
import 'admin_api_service.dart';

class AdminDashboardApiService {
  AdminDashboardApiService._();

  static final AdminDashboardApiService instance =
  AdminDashboardApiService._();

  // ==========================================================
  // ADMIN API SERVICE
  // ==========================================================

  final AdminApiService _adminApiService =
      AdminApiService.instance;

  // ==========================================================
  // GET ADMIN DASHBOARD
  // ==========================================================

  Future<AdminDashboardModel> getDashboard() async {
    final response =
    await _adminApiService.getDashboard();

    // ========================================================
    // SUCCESS
    // ========================================================

    if (response.statusCode >= 200 &&
        response.statusCode < 300) {
      final Map<String, dynamic> data =
      jsonDecode(response.body)
      as Map<String, dynamic>;

      return AdminDashboardModel.fromJson(data);
    }

    // ========================================================
    // ERROR
    // ========================================================

    throw Exception(
      'Failed to load admin dashboard '
          '(Status: ${response.statusCode})',
    );
  }
}