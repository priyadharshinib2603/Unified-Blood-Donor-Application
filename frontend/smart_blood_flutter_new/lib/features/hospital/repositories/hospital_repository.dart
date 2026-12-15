import '../models/hospital_dashboard_response.dart';
import '../models/hospital_model.dart';
import '../models/hospital_profile_response.dart';
import '../models/hospital_statistics_response.dart';
import '../services/hospital_api_service.dart';

class HospitalRepository {
  final HospitalApiService _apiService =
  HospitalApiService();

  // ==========================================
  // GET MY HOSPITAL DASHBOARD
  // ==========================================

  Future<HospitalDashboardResponse>
  getMyHospitalDashboard() async {

    return await _apiService
        .getMyHospitalDashboard();
  }

  // ==========================================
  // GET ALL HOSPITALS
  // ==========================================

  Future<List<HospitalModel>>
  getAllHospitals() async {

    return await _apiService
        .getAllHospitals();
  }

  // ==========================================
  // GET MY HOSPITAL PROFILE
  // ==========================================

  Future<HospitalProfileResponse>
  getMyHospitalProfile() async {

    return await _apiService
        .getMyHospitalProfile();
  }

  // ==========================================
  // UPDATE HOSPITAL PROFILE
  // ==========================================

  Future<HospitalProfileResponse>
  updateHospital(
      int id,
      Map<String, dynamic> data,
      ) async {

    return await _apiService.updateHospital(
      id,
      data,
    );
  }

  // ==========================================
  // GET MY HOSPITAL STATISTICS
  // ==========================================

  Future<HospitalStatisticsResponse>
  getMyHospitalStatistics() async {

    return await _apiService
        .getMyHospitalStatistics();
  }
}