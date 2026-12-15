class AdminDonorModel {
  // ==========================================================
  // IDENTIFICATION
  // ==========================================================

  final int id;
  final int? userId;

  // ==========================================================
  // ACCOUNT
  // ==========================================================

  final String? email;
  final bool enabled;

  // ==========================================================
  // PERSONAL INFORMATION
  // ==========================================================

  final String? fullName;
  final int? age;
  final String? gender;
  final String? bloodGroup;
  final String? phoneNumber;

  // ==========================================================
  // LOCATION
  // ==========================================================

  final String? city;
  final String? district;
  final String? state;
  final String? pincode;

  final double? latitude;
  final double? longitude;

  // ==========================================================
  // MEDICAL INFORMATION
  // ==========================================================

  final double? weight;
  final double? hemoglobinLevel;

  final String? lastDonationDate;

  final bool? pregnant;
  final bool? breastfeeding;
  final bool? recentTattoo;
  final bool? recentIllness;
  final bool? recentTravel;
  final bool? hivPositive;
  final bool? drugUsage;

  // ==========================================================
  // DONOR STATUS
  // ==========================================================

  final bool? eligible;
  final String? eligibilityReason;
  final bool? available;
  final bool? active;

  // ==========================================================
  // AI INFORMATION
  // ==========================================================

  final double? reliabilityScore;
  final double? responseRate;
  final double? averageResponseTime;

  final int? successfulDonations;
  final int? totalDonations;
  final int? totalRequestsAccepted;
  final int? totalRequestsRejected;
  final int? cancelledRequests;
  final int? emergencyResponses;
  final int? totalLogins;

  final bool? aiEnabled;

  final String? lastActive;

  // ==========================================================
  // AUDIT
  // ==========================================================

  final String? createdAt;
  final String? updatedAt;

  // ==========================================================
  // CONSTRUCTOR
  // ==========================================================

  const AdminDonorModel({
    required this.id,
    this.userId,
    this.email,
    required this.enabled,
    this.fullName,
    this.age,
    this.gender,
    this.bloodGroup,
    this.phoneNumber,
    this.city,
    this.district,
    this.state,
    this.pincode,
    this.latitude,
    this.longitude,
    this.weight,
    this.hemoglobinLevel,
    this.lastDonationDate,
    this.pregnant,
    this.breastfeeding,
    this.recentTattoo,
    this.recentIllness,
    this.recentTravel,
    this.hivPositive,
    this.drugUsage,
    this.eligible,
    this.eligibilityReason,
    this.available,
    this.active,
    this.reliabilityScore,
    this.responseRate,
    this.averageResponseTime,
    this.successfulDonations,
    this.totalDonations,
    this.totalRequestsAccepted,
    this.totalRequestsRejected,
    this.cancelledRequests,
    this.emergencyResponses,
    this.totalLogins,
    this.aiEnabled,
    this.lastActive,
    this.createdAt,
    this.updatedAt,
  });

  // ==========================================================
  // JSON → MODEL
  // ==========================================================

  factory AdminDonorModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return AdminDonorModel(
      // --------------------------------------------------------
      // Identification
      // --------------------------------------------------------

      id: (json['id'] ?? 0) as int,

      userId: json['userId'] as int?,

      // --------------------------------------------------------
      // Account
      // --------------------------------------------------------

      email: json['email'] as String?,

      enabled: (json['enabled'] ?? false) as bool,

      // --------------------------------------------------------
      // Personal information
      // --------------------------------------------------------

      fullName: json['fullName'] as String?,

      age: json['age'] as int?,

      gender: json['gender'] as String?,

      bloodGroup: json['bloodGroup'] as String?,

      phoneNumber: json['phoneNumber'] as String?,

      // --------------------------------------------------------
      // Location
      // --------------------------------------------------------

      city: json['city'] as String?,

      district: json['district'] as String?,

      state: json['state'] as String?,

      pincode: json['pincode'] as String?,

      latitude: (json['latitude'] as num?)?.toDouble(),

      longitude: (json['longitude'] as num?)?.toDouble(),

      // --------------------------------------------------------
      // Medical information
      // --------------------------------------------------------

      weight: (json['weight'] as num?)?.toDouble(),

      hemoglobinLevel:
      (json['hemoglobinLevel'] as num?)?.toDouble(),

      lastDonationDate:
      json['lastDonationDate'] as String?,

      pregnant: json['pregnant'] as bool?,

      breastfeeding: json['breastfeeding'] as bool?,

      recentTattoo:
      json['recentTattoo'] as bool?,

      recentIllness:
      json['recentIllness'] as bool?,

      recentTravel:
      json['recentTravel'] as bool?,

      hivPositive:
      json['hivPositive'] as bool?,

      drugUsage:
      json['drugUsage'] as bool?,

      // --------------------------------------------------------
      // Donor status
      // --------------------------------------------------------

      eligible:
      json['eligible'] as bool?,

      eligibilityReason:
      json['eligibilityReason'] as String?,

      available:
      json['available'] as bool?,

      active:
      json['active'] as bool?,

      // --------------------------------------------------------
      // AI information
      // --------------------------------------------------------

      reliabilityScore:
      (json['reliabilityScore'] as num?)?.toDouble(),

      responseRate:
      (json['responseRate'] as num?)?.toDouble(),

      averageResponseTime:
      (json['averageResponseTime'] as num?)?.toDouble(),

      successfulDonations:
      json['successfulDonations'] as int?,

      totalDonations:
      json['totalDonations'] as int?,

      totalRequestsAccepted:
      json['totalRequestsAccepted'] as int?,

      totalRequestsRejected:
      json['totalRequestsRejected'] as int?,

      cancelledRequests:
      json['cancelledRequests'] as int?,

      emergencyResponses:
      json['emergencyResponses'] as int?,

      totalLogins:
      json['totalLogins'] as int?,

      aiEnabled:
      json['aiEnabled'] as bool?,

      lastActive:
      json['lastActive'] as String?,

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