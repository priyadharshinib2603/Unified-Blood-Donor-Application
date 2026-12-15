class HospitalDashboardResponse {
  // ==========================================
  // Hospital Information
  // ==========================================

  final int id;

  final String hospitalName;

  // ==========================================
  // Blood Request Statistics
  // ==========================================

  final int totalBloodRequests;

  // ==========================================
  // Matching Statistics
  // ==========================================

  final int successfulMatches;

  // ==========================================
  // AI Statistics
  // ==========================================

  final double averageResponseTimeMinutes;

  final double aiPriorityScore;

  final double hospitalRating;

  // ==========================================
  // Hospital Status
  // ==========================================

  final String hospitalStatus;

  final String verificationStatus;

  // ==========================================
  // Constructor
  // ==========================================

  const HospitalDashboardResponse({
    required this.id,
    required this.hospitalName,
    required this.totalBloodRequests,
    required this.successfulMatches,
    required this.averageResponseTimeMinutes,
    required this.aiPriorityScore,
    required this.hospitalRating,
    required this.hospitalStatus,
    required this.verificationStatus,
  });

  // ==========================================
  // JSON -> HospitalDashboardResponse
  // ==========================================

  factory HospitalDashboardResponse.fromJson(
      Map<String, dynamic> json,
      ) {
    return HospitalDashboardResponse(
      // ==========================================
      // Hospital Information
      // ==========================================

      id: _parseInt(json["id"]),

      hospitalName:
      json["hospitalName"]?.toString() ?? "",

      // ==========================================
      // Blood Request Statistics
      // ==========================================

      totalBloodRequests:
      _parseInt(json["totalBloodRequests"]),

      // ==========================================
      // Matching Statistics
      // ==========================================

      successfulMatches:
      _parseInt(json["successfulMatches"]),

      // ==========================================
      // AI Statistics
      // ==========================================

      averageResponseTimeMinutes:
      _parseDouble(
        json["averageResponseTimeMinutes"],
      ),

      aiPriorityScore:
      _parseDouble(
        json["aiPriorityScore"],
      ),

      hospitalRating:
      _parseDouble(
        json["hospitalRating"],
      ),

      // ==========================================
      // Hospital Status
      // ==========================================

      hospitalStatus:
      json["hospitalStatus"]?.toString() ?? "",

      verificationStatus:
      json["verificationStatus"]?.toString() ?? "",
    );
  }

  // ==========================================
  // Helper - Parse Integer
  // ==========================================

  static int _parseInt(dynamic value) {
    if (value == null) {
      return 0;
    }

    if (value is int) {
      return value;
    }

    if (value is double) {
      return value.toInt();
    }

    return int.tryParse(
      value.toString(),
    ) ??
        0;
  }

  // ==========================================
  // Helper - Parse Double
  // ==========================================

  static double _parseDouble(dynamic value) {
    if (value == null) {
      return 0.0;
    }

    if (value is double) {
      return value;
    }

    if (value is int) {
      return value.toDouble();
    }

    return double.tryParse(
      value.toString(),
    ) ??
        0.0;
  }
}