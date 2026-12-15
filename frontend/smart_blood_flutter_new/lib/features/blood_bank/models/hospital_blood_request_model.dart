// ============================================================
// HOSPITAL BLOOD REQUEST MODEL
// ============================================================

class HospitalBloodRequestModel {
  // ==========================================================
  // REQUEST INFORMATION
  // ==========================================================

  final int requestId;

  final String status;

  final bool active;

  // ==========================================================
  // PATIENT DETAILS
  // ==========================================================

  final String patientName;

  final int patientAge;

  final String patientContactMobile;

  // ==========================================================
  // BLOOD REQUIREMENT
  // ==========================================================

  final String bloodGroup;

  final int unitsRequired;

  final String reason;

  final String requiredDate;

  // ==========================================================
  // URGENCY INFORMATION
  // ==========================================================

  final String patientCondition;

  final String urgencyLevel;

  final String requiredBefore;

  // ==========================================================
  // CONTACT PERSON
  // ==========================================================

  final String contactPersonName;

  final String contactPersonMobile;

  // ==========================================================
  // HOSPITAL INFORMATION
  // ==========================================================

  final int hospitalId;

  final String hospitalName;

  final String hospitalPhoneNumber;

  final String hospitalCity;

  final String hospitalDistrict;

  final String hospitalAddress;

  // ==========================================================
  // AI INFORMATION
  // ==========================================================

  final double aiPriorityScore;

  final bool aiProcessed;

  final String aiDecision;

  final int recommendedDonors;

  final double searchRadiusKm;

  // ==========================================================
  // INVENTORY / FULFILLMENT
  // ==========================================================

  final int reservedUnits;

  final int? fulfilledByBloodBankId;

  // ==========================================================
  // BLOOD AVAILABILITY
  // ==========================================================

  final int? availableUnits;

  final bool? bloodAvailable;

  final bool? sufficientUnits;

  final String? availabilityStatus;

  // ==========================================================
  // AUDIT
  // ==========================================================

  final String createdAt;

  final String updatedAt;

  // ==========================================================
  // CONSTRUCTOR
  // ==========================================================

  const HospitalBloodRequestModel({
    required this.requestId,
    required this.status,
    required this.active,

    required this.patientName,
    required this.patientAge,
    required this.patientContactMobile,

    required this.bloodGroup,
    required this.unitsRequired,
    required this.reason,
    required this.requiredDate,

    required this.patientCondition,
    required this.urgencyLevel,
    required this.requiredBefore,

    required this.contactPersonName,
    required this.contactPersonMobile,

    required this.hospitalId,
    required this.hospitalName,
    required this.hospitalPhoneNumber,
    required this.hospitalCity,
    required this.hospitalDistrict,
    required this.hospitalAddress,

    required this.aiPriorityScore,
    required this.aiProcessed,
    required this.aiDecision,
    required this.recommendedDonors,
    required this.searchRadiusKm,

    required this.reservedUnits,
    required this.fulfilledByBloodBankId,

    required this.availableUnits,
    required this.bloodAvailable,
    required this.sufficientUnits,
    required this.availabilityStatus,

    required this.createdAt,
    required this.updatedAt,
  });

  // ==========================================================
  // FROM JSON
  // ==========================================================

  factory HospitalBloodRequestModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return HospitalBloodRequestModel(
      requestId: _toInt(json['requestId']),

      status: json['status']?.toString() ?? '',

      active: _toBool(json['active']),

      patientName:
      json['patientName']?.toString() ?? '',

      patientAge:
      _toInt(json['patientAge']),

      patientContactMobile:
      json['patientContactMobile']?.toString() ?? '',

      bloodGroup:
      json['bloodGroup']?.toString() ?? '',

      unitsRequired:
      _toInt(json['unitsRequired']),

      reason:
      json['reason']?.toString() ?? '',

      requiredDate:
      json['requiredDate']?.toString() ?? '',

      patientCondition:
      json['patientCondition']?.toString() ?? '',

      urgencyLevel:
      json['urgencyLevel']?.toString() ?? '',

      requiredBefore:
      json['requiredBefore']?.toString() ?? '',

      contactPersonName:
      json['contactPersonName']?.toString() ?? '',

      contactPersonMobile:
      json['contactPersonMobile']?.toString() ?? '',

      hospitalId:
      _toInt(json['hospitalId']),

      hospitalName:
      json['hospitalName']?.toString() ?? '',

      hospitalPhoneNumber:
      json['hospitalPhoneNumber']?.toString() ?? '',

      hospitalCity:
      json['hospitalCity']?.toString() ?? '',

      hospitalDistrict:
      json['hospitalDistrict']?.toString() ?? '',

      hospitalAddress:
      json['hospitalAddress']?.toString() ?? '',

      aiPriorityScore:
      _toDouble(json['aiPriorityScore']),

      aiProcessed:
      _toBool(json['aiProcessed']),

      aiDecision:
      json['aiDecision']?.toString() ?? '',

      recommendedDonors:
      _toInt(json['recommendedDonors']),

      searchRadiusKm:
      _toDouble(json['searchRadiusKm']),

      reservedUnits:
      _toInt(json['reservedUnits']),

      fulfilledByBloodBankId:
      _toNullableInt(
        json['fulfilledByBloodBankId'],
      ),

      availableUnits:
      _toNullableInt(
        json['availableUnits'],
      ),

      bloodAvailable:
      _toNullableBool(
        json['bloodAvailable'],
      ),

      sufficientUnits:
      _toNullableBool(
        json['sufficientUnits'],
      ),

      availabilityStatus:
      json['availabilityStatus']?.toString(),

      createdAt:
      json['createdAt']?.toString() ?? '',

      updatedAt:
      json['updatedAt']?.toString() ?? '',
    );
  }

  // ==========================================================
  // INTEGER
  // ==========================================================

  static int _toInt(dynamic value) {
    if (value == null) {
      return 0;
    }

    if (value is int) {
      return value;
    }

    if (value is num) {
      return value.toInt();
    }

    return int.tryParse(
      value.toString(),
    ) ??
        0;
  }

  // ==========================================================
  // DOUBLE
  // ==========================================================

  static double _toDouble(dynamic value) {
    if (value == null) {
      return 0.0;
    }

    if (value is double) {
      return value;
    }

    if (value is num) {
      return value.toDouble();
    }

    return double.tryParse(
      value.toString(),
    ) ??
        0.0;
  }

  // ==========================================================
  // BOOLEAN
  // ==========================================================

  static bool _toBool(dynamic value) {
    if (value == null) {
      return false;
    }

    if (value is bool) {
      return value;
    }

    if (value is String) {
      return value.toLowerCase() == 'true';
    }

    if (value is num) {
      return value != 0;
    }

    return false;
  }

  // ==========================================================
  // NULLABLE INTEGER
  // ==========================================================

  static int? _toNullableInt(dynamic value) {
    if (value == null) {
      return null;
    }

    if (value is int) {
      return value;
    }

    if (value is num) {
      return value.toInt();
    }

    return int.tryParse(
      value.toString(),
    );
  }

  // ==========================================================
  // NULLABLE BOOLEAN
  // ==========================================================

  static bool? _toNullableBool(dynamic value) {
    if (value == null) {
      return null;
    }

    if (value is bool) {
      return value;
    }

    if (value is String) {
      final String normalized =
      value.toLowerCase();

      if (normalized == 'true') {
        return true;
      }

      if (normalized == 'false') {
        return false;
      }

      return null;
    }

    if (value is num) {
      return value != 0;
    }

    return null;
  }
}