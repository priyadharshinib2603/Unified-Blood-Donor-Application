class AdminHospitalModel {
  // ==========================================================
  // PRIMARY INFORMATION
  // ==========================================================

  final int id;

  // ==========================================================
  // BASIC HOSPITAL INFORMATION
  // ==========================================================

  final String? hospitalName;
  final String? hospitalType;
  final String? registrationNumber;
  final String? licenseNumber;

  // ==========================================================
  // CONTACT INFORMATION
  // ==========================================================

  final String? email;
  final String? phoneNumber;
  final String? emergencyContact;

  // ==========================================================
  // ADDRESS INFORMATION
  // ==========================================================

  final String? address;
  final String? district;
  final String? city;
  final String? state;
  final String? pincode;

  // ==========================================================
  // FACILITIES
  // ==========================================================

  final bool? bloodBankAvailable;
  final bool? emergencyAvailable;
  final bool? traumaCenter;
  final bool? icuAvailable;
  final bool? organDonationCenter;
  final bool? acceptsEmergencyRequests;
  final bool? is24x7Available;

  // ==========================================================
  // CAPACITY
  // ==========================================================

  final int? totalBeds;
  final int? icuBeds;

  // ==========================================================
  // HOSPITAL STATISTICS
  // ==========================================================

  final int? totalBloodRequests;
  final int? successfulMatches;
  final double? averageResponseTimeMinutes;
  final double? aiPriorityScore;
  final double? hospitalRating;

  // ==========================================================
  // STATUS
  // ==========================================================

  final String? hospitalStatus;
  final String? verificationStatus;
  final bool? active;

  // ==========================================================
  // AUDIT INFORMATION
  // ==========================================================

  final String? createdAt;
  final String? updatedAt;

  // ==========================================================
  // CONSTRUCTOR
  // ==========================================================

  const AdminHospitalModel({
    required this.id,

    this.hospitalName,
    this.hospitalType,
    this.registrationNumber,
    this.licenseNumber,

    this.email,
    this.phoneNumber,
    this.emergencyContact,

    this.address,
    this.district,
    this.city,
    this.state,
    this.pincode,

    this.bloodBankAvailable,
    this.emergencyAvailable,
    this.traumaCenter,
    this.icuAvailable,
    this.organDonationCenter,
    this.acceptsEmergencyRequests,
    this.is24x7Available,

    this.totalBeds,
    this.icuBeds,

    this.totalBloodRequests,
    this.successfulMatches,
    this.averageResponseTimeMinutes,
    this.aiPriorityScore,
    this.hospitalRating,

    this.hospitalStatus,
    this.verificationStatus,
    this.active,

    this.createdAt,
    this.updatedAt,
  });

  // ==========================================================
  // JSON → MODEL
  // ==========================================================

  factory AdminHospitalModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return AdminHospitalModel(
      // --------------------------------------------------------
      // Primary information
      // --------------------------------------------------------

      id: (json['id'] as num?)?.toInt() ?? 0,

      // --------------------------------------------------------
      // Basic hospital information
      // --------------------------------------------------------

      hospitalName:
      json['hospitalName'] as String?,

      hospitalType:
      json['hospitalType'] as String?,

      registrationNumber:
      json['registrationNumber'] as String?,

      licenseNumber:
      json['licenseNumber'] as String?,

      // --------------------------------------------------------
      // Contact information
      // --------------------------------------------------------

      email:
      json['email'] as String?,

      phoneNumber:
      json['phoneNumber'] as String?,

      emergencyContact:
      json['emergencyContact'] as String?,

      // --------------------------------------------------------
      // Address information
      // --------------------------------------------------------

      address:
      json['address'] as String?,

      district:
      json['district'] as String?,

      city:
      json['city'] as String?,

      state:
      json['state'] as String?,

      pincode:
      json['pincode'] as String?,

      // --------------------------------------------------------
      // Facilities
      // --------------------------------------------------------

      bloodBankAvailable:
      json['bloodBankAvailable'] as bool?,

      emergencyAvailable:
      json['emergencyAvailable'] as bool?,

      traumaCenter:
      json['traumaCenter'] as bool?,

      icuAvailable:
      json['icuAvailable'] as bool?,

      organDonationCenter:
      json['organDonationCenter'] as bool?,

      acceptsEmergencyRequests:
      json['acceptsEmergencyRequests'] as bool?,

      is24x7Available:
      json['is24x7Available'] as bool?,

      // --------------------------------------------------------
      // Capacity
      // --------------------------------------------------------

      totalBeds:
      (json['totalBeds'] as num?)?.toInt(),

      icuBeds:
      (json['icuBeds'] as num?)?.toInt(),

      // --------------------------------------------------------
      // Hospital statistics
      // --------------------------------------------------------

      totalBloodRequests:
      (json['totalBloodRequests'] as num?)?.toInt(),

      successfulMatches:
      (json['successfulMatches'] as num?)?.toInt(),

      averageResponseTimeMinutes:
      (json['averageResponseTimeMinutes'] as num?)
          ?.toDouble(),

      aiPriorityScore:
      (json['aiPriorityScore'] as num?)
          ?.toDouble(),

      hospitalRating:
      (json['hospitalRating'] as num?)
          ?.toDouble(),

      // --------------------------------------------------------
      // Status
      // --------------------------------------------------------

      hospitalStatus:
      json['hospitalStatus'] as String?,

      verificationStatus:
      json['verificationStatus'] as String?,

      active:
      json['active'] as bool?,

      // --------------------------------------------------------
      // Audit information
      // --------------------------------------------------------

      createdAt:
      json['createdAt'] as String?,

      updatedAt:
      json['updatedAt'] as String?,
    );
  }
}