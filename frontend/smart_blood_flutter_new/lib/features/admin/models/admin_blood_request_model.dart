class AdminBloodRequestModel {
  final int id;
  final int reservedUnits;

  // Patient information
  final String patientName;
  final int patientAge;
  final String patientContactMobile;

  // Blood requirement
  final String bloodGroup;
  final int unitsRequired;
  final String reason;

  // Urgency
  final String? patientCondition;
  final String urgencyLevel;
  final String? requiredDate;
  final String? requiredBefore;

  // Contact
  final String contactPersonName;
  final String contactPersonMobile;

  // Status
  final String status;
  final bool active;

  // AI information
  final double aiPriorityScore;
  final bool aiProcessed;
  final int recommendedDonors;
  final String? aiDecision;
  final double searchRadiusKm;

  // Hospital information
  final int? hospitalId;
  final String? hospitalName;
  final String? hospitalCity;
  final String? hospitalDistrict;
  final String? hospitalState;

  // Audit
  final String? createdAt;
  final String? updatedAt;

  AdminBloodRequestModel({
    required this.id,
    required this.reservedUnits,
    required this.patientName,
    required this.patientAge,
    required this.patientContactMobile,
    required this.bloodGroup,
    required this.unitsRequired,
    required this.reason,
    this.patientCondition,
    required this.urgencyLevel,
    this.requiredDate,
    this.requiredBefore,
    required this.contactPersonName,
    required this.contactPersonMobile,
    required this.status,
    required this.active,
    required this.aiPriorityScore,
    required this.aiProcessed,
    required this.recommendedDonors,
    this.aiDecision,
    required this.searchRadiusKm,
    this.hospitalId,
    this.hospitalName,
    this.hospitalCity,
    this.hospitalDistrict,
    this.hospitalState,
    this.createdAt,
    this.updatedAt,
  });

  factory AdminBloodRequestModel.fromJson(
      Map<String, dynamic> json) {
    return AdminBloodRequestModel(
      id: json['id'] ?? 0,

      reservedUnits:
      json['reservedUnits'] ?? 0,

      patientName:
      json['patientName'] ?? '',

      patientAge:
      json['patientAge'] ?? 0,

      patientContactMobile:
      json['patientContactMobile'] ?? '',

      bloodGroup:
      json['bloodGroup'] ?? '',

      unitsRequired:
      json['unitsRequired'] ?? 0,

      reason:
      json['reason'] ?? '',

      patientCondition:
      json['patientCondition'],

      urgencyLevel:
      json['urgencyLevel'] ?? '',

      requiredDate:
      json['requiredDate'],

      requiredBefore:
      json['requiredBefore'],

      contactPersonName:
      json['contactPersonName'] ?? '',

      contactPersonMobile:
      json['contactPersonMobile'] ?? '',

      status:
      json['status'] ?? '',

      active:
      json['active'] ?? true,

      aiPriorityScore:
      (json['aiPriorityScore'] as num?)?.toDouble() ?? 0.0,

      aiProcessed:
      json['aiProcessed'] ?? false,

      recommendedDonors:
      json['recommendedDonors'] ?? 0,

      aiDecision:
      json['aiDecision'],

      searchRadiusKm:
      (json['searchRadiusKm'] as num?)?.toDouble() ?? 0.0,

      hospitalId:
      json['hospitalId'],

      hospitalName:
      json['hospitalName'],

      hospitalCity:
      json['hospitalCity'],

      hospitalDistrict:
      json['hospitalDistrict'],

      hospitalState:
      json['hospitalState'],

      createdAt:
      json['createdAt'],

      updatedAt:
      json['updatedAt'],
    );
  }
}