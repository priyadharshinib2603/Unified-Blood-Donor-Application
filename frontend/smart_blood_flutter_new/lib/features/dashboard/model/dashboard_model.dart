class DashboardModel {
  final int totalDonors;
  final int eligibleDonors;
  final int totalHospitals;
  final int totalBloodBanks;
  final int totalRequests;
  final int pendingRequests;
  final int fulfilledRequests;
  final int totalInventoryRecords;
  final int totalBloodUnits;

  DashboardModel({
    required this.totalDonors,
    required this.eligibleDonors,
    required this.totalHospitals,
    required this.totalBloodBanks,
    required this.totalRequests,
    required this.pendingRequests,
    required this.fulfilledRequests,
    required this.totalInventoryRecords,
    required this.totalBloodUnits,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      totalDonors: json["totalDonors"],
      eligibleDonors: json["eligibleDonors"],
      totalHospitals: json["totalHospitals"],
      totalBloodBanks: json["totalBloodBanks"],
      totalRequests: json["totalRequests"],
      pendingRequests: json["pendingRequests"],
      fulfilledRequests: json["fulfilledRequests"],
      totalInventoryRecords: json["totalInventoryRecords"],
      totalBloodUnits: json["totalBloodUnits"],
    );
  }
}