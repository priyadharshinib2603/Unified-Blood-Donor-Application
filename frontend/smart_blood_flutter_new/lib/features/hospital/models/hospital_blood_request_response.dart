class HospitalBloodRequestResponse {

  // ==========================================
  // Blood Request Information
  // ==========================================

  final int id;


  // ==========================================
  // Patient Information
  // ==========================================

  final String patientName;
  final int patientAge;
  final String patientContactMobile;


  // ==========================================
  // Blood Requirement
  // ==========================================

  final String bloodGroup;
  final int unitsRequired;
  final String reason;
  final String requiredDate;


  // ==========================================
  // Urgency Information
  // ==========================================

  final String patientCondition;
  final String urgencyLevel;
  final String? requiredBefore;


  // ==========================================
  // Contact Information
  // ==========================================

  final String contactPersonName;
  final String contactPersonMobile;


  // ==========================================
  // Request Status
  // ==========================================

  final String status;


  // ==========================================
  // AI INFORMATION
  // ==========================================

  final double aiPriorityScore;
  final bool aiProcessed;
  final int recommendedDonors;
  final String? aiDecision;
  final double searchRadiusKm;


  // ==========================================
  // Audit Information
  // ==========================================

  final String createdAt;
  final String updatedAt;


  // ==========================================
  // Constructor
  // ==========================================

  const HospitalBloodRequestResponse({

    required this.id,

    required this.patientName,
    required this.patientAge,
    required this.patientContactMobile,

    required this.bloodGroup,
    required this.unitsRequired,
    required this.reason,
    required this.requiredDate,

    required this.patientCondition,
    required this.urgencyLevel,
    this.requiredBefore,

    required this.contactPersonName,
    required this.contactPersonMobile,

    required this.status,

    // AI
    required this.aiPriorityScore,
    required this.aiProcessed,
    required this.recommendedDonors,
    this.aiDecision,
    required this.searchRadiusKm,

    required this.createdAt,
    required this.updatedAt,
  });


  // ==========================================
  // JSON → HospitalBloodRequestResponse
  // ==========================================

  factory HospitalBloodRequestResponse.fromJson(
      Map<String, dynamic> json,
      ) {

    return HospitalBloodRequestResponse(

      // ==========================================
      // Blood Request Information
      // ==========================================
      //
      // Backend sends:
      //
      // "requestId": 6
      //
      // So we MUST read requestId here.
      //
      // ==========================================

      id: json["requestId"] ?? json["id"] ?? 0,


      // ==========================================
      // Patient Information
      // ==========================================

      patientName:
      json["patientName"] ?? "",

      patientAge:
      json["patientAge"] ?? 0,

      patientContactMobile:
      json["patientContactMobile"] ?? "",


      // ==========================================
      // Blood Requirement
      // ==========================================

      bloodGroup:
      json["bloodGroup"] ?? "",

      unitsRequired:
      json["unitsRequired"] ?? 0,

      reason:
      json["reason"] ?? "",

      requiredDate:
      json["requiredDate"] ?? "",


      // ==========================================
      // Urgency Information
      // ==========================================

      patientCondition:
      json["patientCondition"] ?? "",

      urgencyLevel:
      json["urgencyLevel"] ?? "",

      requiredBefore:
      json["requiredBefore"],


      // ==========================================
      // Contact Information
      // ==========================================

      contactPersonName:
      json["contactPersonName"] ?? "",

      contactPersonMobile:
      json["contactPersonMobile"] ?? "",


      // ==========================================
      // Request Status
      // ==========================================

      status:
      json["status"] ?? "PENDING",


      // ==========================================
      // AI INFORMATION
      // ==========================================

      aiPriorityScore:
      (json["aiPriorityScore"] as num?)
          ?.toDouble() ??
          0.0,

      aiProcessed:
      json["aiProcessed"] ?? false,

      recommendedDonors:
      json["recommendedDonors"] ?? 0,

      aiDecision:
      json["aiDecision"],

      searchRadiusKm:
      (json["searchRadiusKm"] as num?)
          ?.toDouble() ??
          25.0,


      // ==========================================
      // Audit Information
      // ==========================================

      createdAt:
      json["createdAt"] ?? "",

      updatedAt:
      json["updatedAt"] ?? "",
    );
  }
}