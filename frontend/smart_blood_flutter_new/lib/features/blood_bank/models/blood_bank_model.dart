class BloodBankModel {
  final int? id;

  final String bloodBankName;
  final String bloodBankType;
  final String licenseNumber;

  final String address;
  final String district;
  final String city;
  final String state;
  final String pincode;

  final String contactNumber;
  final String email;

  final double? latitude;
  final double? longitude;

  final bool verified;
  final bool active;

  // ==========================================================
  // ADDITIONAL BLOOD BANK INFORMATION
  // ==========================================================

  final double bloodBankRating;
  final double aiPriorityScore;
  final String emergencyLevel;

  // ==========================================================
  // CONSTRUCTOR
  // ==========================================================

  BloodBankModel({
    this.id,
    required this.bloodBankName,
    required this.bloodBankType,
    required this.licenseNumber,
    required this.address,
    required this.district,
    required this.city,
    required this.state,
    required this.pincode,
    required this.contactNumber,
    required this.email,
    this.latitude,
    this.longitude,
    this.verified = false,
    this.active = true,
    this.bloodBankRating = 0.0,
    this.aiPriorityScore = 0.0,
    this.emergencyLevel = "NORMAL",
  });

  // ==========================================================
  // PHONE NUMBER COMPATIBILITY GETTER
  // ==========================================================

  String get phoneNumber => contactNumber;

  // ==========================================================
  // FROM JSON
  // ==========================================================

  factory BloodBankModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return BloodBankModel(
      id: json["id"],

      bloodBankName:
      json["bloodBankName"] ?? "",

      bloodBankType:
      json["bloodBankType"] ?? "",

      licenseNumber:
      json["licenseNumber"] ?? "",

      address:
      json["address"] ?? "",

      district:
      json["district"] ?? "",

      city:
      json["city"] ?? "",

      state:
      json["state"] ?? "",

      pincode:
      json["pincode"] ?? "",

      contactNumber:
      json["contactNumber"] ??
          json["phoneNumber"] ??
          "",

      email:
      json["email"] ?? "",

      latitude:
      json["latitude"] != null
          ? (json["latitude"] as num).toDouble()
          : null,

      longitude:
      json["longitude"] != null
          ? (json["longitude"] as num).toDouble()
          : null,

      verified:
      json["verified"] ?? false,

      active:
      json["active"] ?? true,

      bloodBankRating:
      json["bloodBankRating"] != null
          ? (json["bloodBankRating"] as num).toDouble()
          : 0.0,

      aiPriorityScore:
      json["aiPriorityScore"] != null
          ? (json["aiPriorityScore"] as num).toDouble()
          : 0.0,

      emergencyLevel:
      json["emergencyLevel"] ?? "NORMAL",
    );
  }

  // ==========================================================
  // TO JSON
  // ==========================================================

  Map<String, dynamic> toJson() {
    return {
      "id": id,

      "bloodBankName":
      bloodBankName,

      "bloodBankType":
      bloodBankType,

      "licenseNumber":
      licenseNumber,

      "address":
      address,

      "district":
      district,

      "city":
      city,

      "state":
      state,

      "pincode":
      pincode,

      "contactNumber":
      contactNumber,

      "email":
      email,

      "latitude":
      latitude,

      "longitude":
      longitude,

      "verified":
      verified,

      "active":
      active,

      "bloodBankRating":
      bloodBankRating,

      "aiPriorityScore":
      aiPriorityScore,

      "emergencyLevel":
      emergencyLevel,
    };
  }
}