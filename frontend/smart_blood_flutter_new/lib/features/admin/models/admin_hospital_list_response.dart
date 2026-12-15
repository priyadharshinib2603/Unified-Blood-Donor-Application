import 'admin_hospital_model.dart';

class AdminHospitalListResponse {
  final List<AdminHospitalModel> hospitals;

  final int currentPage;
  final int totalPages;
  final int totalHospitals;

  final bool hasNext;
  final bool hasPrevious;

  const AdminHospitalListResponse({
    required this.hospitals,
    required this.currentPage,
    required this.totalPages,
    required this.totalHospitals,
    required this.hasNext,
    required this.hasPrevious,
  });

  factory AdminHospitalListResponse.fromJson(
      Map<String, dynamic> json,
      ) {
    return AdminHospitalListResponse(
      hospitals:
      (json['hospitals'] as List<dynamic>? ?? [])
          .map(
            (item) => AdminHospitalModel.fromJson(
          item as Map<String, dynamic>,
        ),
      )
          .toList(),

      currentPage:
      (json['currentPage'] as num?)?.toInt() ?? 0,

      totalPages:
      (json['totalPages'] as num?)?.toInt() ?? 0,

      totalHospitals:
      (json['totalHospitals'] as num?)?.toInt() ?? 0,

      hasNext:
      json['hasNext'] as bool? ?? false,

      hasPrevious:
      json['hasPrevious'] as bool? ?? false,
    );
  }
}