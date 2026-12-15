class AdminBloodBankModel {
  // ==========================================================
  // PRIMARY INFORMATION
  // ==========================================================

  final int id;

  // ==========================================================
  // BASIC INFORMATION
  // ==========================================================

  final String? bloodBankName;
  final String? bloodBankType;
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
  // GPS LOCATION
  // ==========================================================

  final double? latitude;
  final double? longitude;

  // ==========================================================
  // ASSOCIATED HOSPITAL
  // ==========================================================

  final int? hospitalId;
  final String? hospitalName;

  // ==========================================================
  // FACILITIES
  // ==========================================================

  final bool? componentSeparationAvailable;
  final bool? emergencyServiceAvailable;
  final bool? storageFacilityAvailable;
  final bool? is24x7Available;
  final int? emergencyLevel;

  // ==========================================================
  // AI STATISTICS
  // ==========================================================

  final double? aiPriorityScore;
  final double? bloodBankRating;

  // ==========================================================
  // STATUS
  // ==========================================================

  final String? bloodBankStatus;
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

  const AdminBloodBankModel({
    required this.id,
    this.bloodBankName,
    this.bloodBankType,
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
    this.latitude,
    this.longitude,
    this.hospitalId,
    this.hospitalName,
    this.componentSeparationAvailable,
    this.emergencyServiceAvailable,
    this.storageFacilityAvailable,
    this.is24x7Available,
    this.emergencyLevel,
    this.aiPriorityScore,
    this.bloodBankRating,
    this.bloodBankStatus,
    this.verificationStatus,
    this.active,
    this.createdAt,
    this.updatedAt,
  });

  // ==========================================================
  // JSON → MODEL
  // ==========================================================

  factory AdminBloodBankModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return AdminBloodBankModel(
      // --------------------------------------------------------
      // Primary
      // --------------------------------------------------------

      id: (json['id'] as num?)?.toInt() ?? 0,

      // --------------------------------------------------------
      // Basic
      // --------------------------------------------------------

      bloodBankName:
      json['bloodBankName'] as String?,

      bloodBankType:
      json['bloodBankType'] as String?,

      registrationNumber:
      json['registrationNumber'] as String?,

      licenseNumber:
      json['licenseNumber'] as String?,

      // --------------------------------------------------------
      // Contact
      // --------------------------------------------------------

      email:
      json['email'] as String?,

      phoneNumber:
      json['phoneNumber'] as String?,

      emergencyContact:
      json['emergencyContact'] as String?,

      // --------------------------------------------------------
      // Address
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
      // GPS
      // --------------------------------------------------------

      latitude:
      (json['latitude'] as num?)?.toDouble(),

      longitude:
      (json['longitude'] as num?)?.toDouble(),

      // --------------------------------------------------------
      // Associated Hospital
      // --------------------------------------------------------

      hospitalId:
      (json['hospitalId'] as num?)?.toInt(),

      hospitalName:
      json['hospitalName'] as String?,

      // --------------------------------------------------------
      // Facilities
      // --------------------------------------------------------

      componentSeparationAvailable:
      json['componentSeparationAvailable'] as bool?,

      emergencyServiceAvailable:
      json['emergencyServiceAvailable'] as bool?,

      storageFacilityAvailable:
      json['storageFacilityAvailable'] as bool?,

      is24x7Available:
      json['is24x7Available'] as bool?,

      emergencyLevel:
      (json['emergencyLevel'] as num?)?.toInt(),

      // --------------------------------------------------------
      // AI
      // --------------------------------------------------------

      aiPriorityScore:
      (json['aiPriorityScore'] as num?)?.toDouble(),

      bloodBankRating:
      (json['bloodBankRating'] as num?)?.toDouble(),

      // --------------------------------------------------------
      // Status
      // --------------------------------------------------------

      bloodBankStatus:
      json['bloodBankStatus'] as String?,

      verificationStatus:
      json['verificationStatus'] as String?,

      active:
      json['active'] as bool?,

      // --------------------------------------------------------
      // Audit
      // --------------------------------------------------------

      createdAt:
      json['createdAt'] as String?,

      updatedAt:
      json['updatedAt'] as String?,
    );
  }
}