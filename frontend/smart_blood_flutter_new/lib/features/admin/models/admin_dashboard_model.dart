class AdminDashboardModel {
  // ==========================================================
  // DONOR STATISTICS
  // ==========================================================

  final int totalDonors;
  final int activeDonors;
  final int eligibleDonors;
  final int availableDonors;

  // ==========================================================
  // HOSPITAL STATISTICS
  // ==========================================================

  final int totalHospitals;
  final int activeHospitals;
  final int pendingHospitalVerifications;

  // ==========================================================
  // BLOOD BANK STATISTICS
  // ==========================================================

  final int totalBloodBanks;
  final int activeBloodBanks;
  final int pendingBloodBankVerifications;

  // ==========================================================
  // BLOOD REQUEST STATISTICS
  // ==========================================================

  final int totalBloodRequests;
  final int activeBloodRequests;
  final int pendingBloodRequests;
  final int emergencyBloodRequests;

  // ==========================================================
  // AI STATISTICS
  // ==========================================================

  final int aiProcessedRequests;
  final int aiUnprocessedRequests;

  // ==========================================================
  // SYSTEM SUMMARY
  // ==========================================================

  final int totalRegisteredUsers;

  // ==========================================================
  // CONSTRUCTOR
  // ==========================================================

  const AdminDashboardModel({
    required this.totalDonors,
    required this.activeDonors,
    required this.eligibleDonors,
    required this.availableDonors,
    required this.totalHospitals,
    required this.activeHospitals,
    required this.pendingHospitalVerifications,
    required this.totalBloodBanks,
    required this.activeBloodBanks,
    required this.pendingBloodBankVerifications,
    required this.totalBloodRequests,
    required this.activeBloodRequests,
    required this.pendingBloodRequests,
    required this.emergencyBloodRequests,
    required this.aiProcessedRequests,
    required this.aiUnprocessedRequests,
    required this.totalRegisteredUsers,
  });

  // ==========================================================
  // JSON → MODEL
  // ==========================================================

  factory AdminDashboardModel.fromJson(
      Map<String, dynamic> json) {
    return AdminDashboardModel(
      totalDonors:
      (json['totalDonors'] ?? 0) as int,

      activeDonors:
      (json['activeDonors'] ?? 0) as int,

      eligibleDonors:
      (json['eligibleDonors'] ?? 0) as int,

      availableDonors:
      (json['availableDonors'] ?? 0) as int,

      totalHospitals:
      (json['totalHospitals'] ?? 0) as int,

      activeHospitals:
      (json['activeHospitals'] ?? 0) as int,

      pendingHospitalVerifications:
      (json['pendingHospitalVerifications'] ?? 0)
      as int,

      totalBloodBanks:
      (json['totalBloodBanks'] ?? 0) as int,

      activeBloodBanks:
      (json['activeBloodBanks'] ?? 0) as int,

      pendingBloodBankVerifications:
      (json['pendingBloodBankVerifications'] ?? 0)
      as int,

      totalBloodRequests:
      (json['totalBloodRequests'] ?? 0) as int,

      activeBloodRequests:
      (json['activeBloodRequests'] ?? 0) as int,

      pendingBloodRequests:
      (json['pendingBloodRequests'] ?? 0) as int,

      emergencyBloodRequests:
      (json['emergencyBloodRequests'] ?? 0) as int,

      aiProcessedRequests:
      (json['aiProcessedRequests'] ?? 0) as int,

      aiUnprocessedRequests:
      (json['aiUnprocessedRequests'] ?? 0) as int,

      totalRegisteredUsers:
      (json['totalRegisteredUsers'] ?? 0) as int,
    );
  }
}