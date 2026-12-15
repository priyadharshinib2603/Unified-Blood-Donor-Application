class BloodRequestModel {
  // ==========================================================
  // BASIC REQUEST INFORMATION
  // ==========================================================

  final int? id;

  final String patientName;
  final String bloodGroup;
  final int unitsRequired;

  // ==========================================================
  // HOSPITAL INFORMATION
  // ==========================================================

  final String hospitalName;
  final String hospitalAddress;

  // ==========================================================
  // REQUEST DETAILS
  // ==========================================================

  final String reason;
  final String requiredDate;

  // ==========================================================
  // CONTACT INFORMATION
  // ==========================================================

  final String contactPersonName;
  final String contactPersonMobile;

  // ==========================================================
  // GUARDIAN INFORMATION
  // ==========================================================

  final String guardianName;
  final String guardianMobile;

  // ==========================================================
  // STATUS INFORMATION
  // ==========================================================

  final String? status;
  final String? createdAt;

  // ==========================================================
  // CONSTRUCTOR
  // ==========================================================

  BloodRequestModel({
    this.id,

    required this.patientName,
    required this.bloodGroup,
    required this.unitsRequired,

    required this.hospitalName,
    required this.hospitalAddress,

    required this.reason,
    required this.requiredDate,

    required this.contactPersonName,
    required this.contactPersonMobile,

    required this.guardianName,
    required this.guardianMobile,

    this.status,
    this.createdAt,
  });

  // ==========================================================
  // FROM JSON
  // ==========================================================

  factory BloodRequestModel.fromJson(
      Map<String, dynamic> json,
      ) {
    // --------------------------------------------------------
    // REQUEST ID
    // --------------------------------------------------------
    //
    // Backend may return either:
    //
    // "id": 1
    //
    // OR
    //
    // "requestId": 1
    //
    // We support both.
    //

    int? requestId;

    if (json['id'] != null) {
      requestId = int.tryParse(
        json['id'].toString(),
      );
    } else if (json['requestId'] != null) {
      requestId = int.tryParse(
        json['requestId'].toString(),
      );
    }

    // ========================================================
    // CREATE MODEL
    // ========================================================

    return BloodRequestModel(
      // ------------------------------------------------------
      // ID
      // ------------------------------------------------------

      id: requestId,

      // ------------------------------------------------------
      // PATIENT
      // ------------------------------------------------------

      patientName:
      json['patientName']?.toString() ??
          'Unknown',

      // ------------------------------------------------------
      // BLOOD GROUP
      // ------------------------------------------------------

      bloodGroup:
      json['bloodGroup']?.toString() ??
          'Unknown',

      // ------------------------------------------------------
      // UNITS REQUIRED
      // ------------------------------------------------------

      unitsRequired:
      json['unitsRequired'] == null
          ? 0
          : int.tryParse(
        json['unitsRequired'].toString(),
      ) ??
          0,

      // ------------------------------------------------------
      // HOSPITAL NAME
      // ------------------------------------------------------

      hospitalName:
      json['hospitalName']?.toString() ??
          'Unknown Hospital',

      // ------------------------------------------------------
      // HOSPITAL ADDRESS
      // ------------------------------------------------------

      hospitalAddress:
      json['hospitalAddress']?.toString() ??
          'Address not available',

      // ------------------------------------------------------
      // REASON
      // ------------------------------------------------------

      reason:
      json['reason']?.toString() ??
          'Not specified',

      // ------------------------------------------------------
      // REQUIRED DATE
      // ------------------------------------------------------

      requiredDate:
      json['requiredDate']?.toString() ??
          '',

      // ------------------------------------------------------
      // CONTACT PERSON NAME
      // ------------------------------------------------------

      contactPersonName:
      json['contactPersonName']?.toString() ??
          'Not available',

      // ------------------------------------------------------
      // CONTACT PERSON MOBILE
      // ------------------------------------------------------

      contactPersonMobile:
      json['contactPersonMobile']?.toString() ??
          'Not available',

      // ------------------------------------------------------
      // GUARDIAN NAME
      // ------------------------------------------------------

      guardianName:
      json['guardianName']?.toString() ??
          'Not available',

      // ------------------------------------------------------
      // GUARDIAN MOBILE
      // ------------------------------------------------------

      guardianMobile:
      json['guardianMobile']?.toString() ??
          'Not available',

      // ------------------------------------------------------
      // STATUS
      // ------------------------------------------------------

      status:
      json['status']?.toString(),

      // ------------------------------------------------------
      // CREATED AT
      // ------------------------------------------------------

      createdAt:
      json['createdAt']?.toString(),
    );
  }

  // ==========================================================
  // TO JSON
  // ==========================================================

  Map<String, dynamic> toJson() {
    return {
      // Request ID
      'id': id,

      // Patient
      'patientName': patientName,

      // Blood information
      'bloodGroup': bloodGroup,
      'unitsRequired': unitsRequired,

      // Hospital
      'hospitalName': hospitalName,
      'hospitalAddress': hospitalAddress,

      // Request details
      'reason': reason,
      'requiredDate': requiredDate,

      // Contact person
      'contactPersonName': contactPersonName,
      'contactPersonMobile': contactPersonMobile,

      // Guardian
      'guardianName': guardianName,
      'guardianMobile': guardianMobile,

      // Status
      'status': status,

      // Created time
      'createdAt': createdAt,
    };
  }
}