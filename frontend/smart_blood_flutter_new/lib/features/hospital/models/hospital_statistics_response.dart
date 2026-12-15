class HospitalStatisticsResponse {
  // ==========================================
  // Hospital Information
  // ==========================================

  final int id;

  final String hospitalName;

  // ==========================================
  // Blood Request Statistics
  // ==========================================

  final int totalBloodRequests;

  final int successfulMatches;

  // ==========================================
  // Response Performance
  // ==========================================

  final double averageResponseTimeMinutes;

  // ==========================================
  // AI Statistics
  // ==========================================

  final double aiPriorityScore;

  // ==========================================
  // Hospital Rating
  // ==========================================

  final double hospitalRating;

  // ==========================================
  // Hospital Capacity
  // ==========================================

  final int totalBeds;

  final int icuBeds;

  // ==========================================
  // Hospital Facilities
  // ==========================================

  final bool traumaCenter;

  final bool icuAvailable;

  final bool organDonationCenter;

  final bool acceptsEmergencyRequests;

  final bool is24x7Available;

  // ==========================================
  // Hospital Status
  // ==========================================

  final String hospitalStatus;

  final String verificationStatus;

  // ==========================================
  // Constructor
  // ==========================================

  const HospitalStatisticsResponse({
    required this.id,
    required this.hospitalName,

    // Blood Request Statistics
    required this.totalBloodRequests,
    required this.successfulMatches,

    // Response Performance
    required this.averageResponseTimeMinutes,

    // AI Statistics
    required this.aiPriorityScore,

    // Hospital Rating
    required this.hospitalRating,

    // Hospital Capacity
    required this.totalBeds,
    required this.icuBeds,

    // Hospital Facilities
    required this.traumaCenter,
    required this.icuAvailable,
    required this.organDonationCenter,
    required this.acceptsEmergencyRequests,
    required this.is24x7Available,

    // Hospital Status
    required this.hospitalStatus,
    required this.verificationStatus,
  });

  // ==========================================
  // JSON -> HospitalStatisticsResponse
  // ==========================================

  factory HospitalStatisticsResponse.fromJson(
      Map<String, dynamic> json,
      ) {
    return HospitalStatisticsResponse(

      // ==========================================
      // Hospital Information
      // ==========================================

      id: json["id"] ?? 0,

      hospitalName:
      json["hospitalName"] ?? "",

      // ==========================================
      // Blood Request Statistics
      // ==========================================

      totalBloodRequests:
      json["totalBloodRequests"] ?? 0,

      successfulMatches:
      json["successfulMatches"] ?? 0,

      // ==========================================
      // Response Performance
      // ==========================================

      averageResponseTimeMinutes:
      (json["averageResponseTimeMinutes"] ?? 0)
          .toDouble(),

      // ==========================================
      // AI Statistics
      // ==========================================

      aiPriorityScore:
      (json["aiPriorityScore"] ?? 0)
          .toDouble(),

      // ==========================================
      // Hospital Rating
      // ==========================================

      hospitalRating:
      (json["hospitalRating"] ?? 0)
          .toDouble(),

      // ==========================================
      // Hospital Capacity
      // ==========================================

      totalBeds:
      json["totalBeds"] ?? 0,

      icuBeds:
      json["icuBeds"] ?? 0,

      // ==========================================
      // Hospital Facilities
      // ==========================================

      traumaCenter:
      json["traumaCenter"] ?? false,

      icuAvailable:
      json["icuAvailable"] ?? false,

      organDonationCenter:
      json["organDonationCenter"] ?? false,

      acceptsEmergencyRequests:
      json["acceptsEmergencyRequests"] ?? false,

      is24x7Available:
      json["is24x7Available"] ?? false,

      // ==========================================
      // Hospital Status
      // ==========================================

      hospitalStatus:
      json["hospitalStatus"] ?? "",

      verificationStatus:
      json["verificationStatus"] ?? "",
    );
  }
}