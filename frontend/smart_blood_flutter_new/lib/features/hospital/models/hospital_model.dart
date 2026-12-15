class HospitalModel {
  final int id;

  // Basic Information
  final String hospitalName;
  final String hospitalType;
  final String registrationNumber;
  final String licenseNumber;

  // Contact Information
  final String email;
  final String phoneNumber;
  final String emergencyContact;

  // Address
  final String address;
  final String district;
  final String city;
  final String state;
  final String pincode;

  // Location
  final double latitude;
  final double longitude;

  // Facilities
  final bool bloodBankAvailable;
  final bool emergencyAvailable;
  final bool traumaCenter;
  final bool icuAvailable;
  final bool organDonationCenter;
  final bool acceptsEmergencyRequests;
  final bool is24x7Available;

  // Capacity
  final int totalBeds;
  final int icuBeds;
  final int bloodStorageCapacity;

  // Emergency
  final int emergencyLevel;

  // AI Statistics
  final int totalBloodRequests;
  final int successfulMatches;
  final double averageResponseTimeMinutes;
  final double aiPriorityScore;
  final double hospitalRating;

  // Status
  final String hospitalStatus;
  final String verificationStatus;
  final bool active;

  // Audit
  final DateTime? createdAt;
  final DateTime? updatedAt;

  HospitalModel({
    required this.id,
    required this.hospitalName,
    required this.hospitalType,
    required this.registrationNumber,
    required this.licenseNumber,
    required this.email,
    required this.phoneNumber,
    required this.emergencyContact,
    required this.address,
    required this.district,
    required this.city,
    required this.state,
    required this.pincode,
    required this.latitude,
    required this.longitude,
    required this.bloodBankAvailable,
    required this.emergencyAvailable,
    required this.traumaCenter,
    required this.icuAvailable,
    required this.organDonationCenter,
    required this.acceptsEmergencyRequests,
    required this.is24x7Available,
    required this.totalBeds,
    required this.icuBeds,
    required this.bloodStorageCapacity,
    required this.emergencyLevel,
    required this.totalBloodRequests,
    required this.successfulMatches,
    required this.averageResponseTimeMinutes,
    required this.aiPriorityScore,
    required this.hospitalRating,
    required this.hospitalStatus,
    required this.verificationStatus,
    required this.active,
    this.createdAt,
    this.updatedAt,
  });

  factory HospitalModel.fromJson(Map<String, dynamic> json) {
    return HospitalModel(
      id: json['id'] ?? 0,

      hospitalName: json['hospitalName'] ?? '',
      hospitalType: json['hospitalType'] ?? '',

      registrationNumber: json['registrationNumber'] ?? '',
      licenseNumber: json['licenseNumber'] ?? '',

      email: json['email'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      emergencyContact: json['emergencyContact'] ?? '',

      address: json['address'] ?? '',
      district: json['district'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      pincode: json['pincode'] ?? '',

      latitude: (json['latitude'] ?? 0).toDouble(),
      longitude: (json['longitude'] ?? 0).toDouble(),

      bloodBankAvailable: json['bloodBankAvailable'] ?? false,
      emergencyAvailable: json['emergencyAvailable'] ?? false,
      traumaCenter: json['traumaCenter'] ?? false,
      icuAvailable: json['icuAvailable'] ?? false,
      organDonationCenter: json['organDonationCenter'] ?? false,
      acceptsEmergencyRequests:
      json['acceptsEmergencyRequests'] ?? false,
      is24x7Available: json['is24x7Available'] ?? false,

      totalBeds: json['totalBeds'] ?? 0,
      icuBeds: json['icuBeds'] ?? 0,
      bloodStorageCapacity:
      json['bloodStorageCapacity'] ?? 0,

      emergencyLevel: json['emergencyLevel'] ?? 1,

      totalBloodRequests:
      json['totalBloodRequests'] ?? 0,
      successfulMatches:
      json['successfulMatches'] ?? 0,

      averageResponseTimeMinutes:
      (json['averageResponseTimeMinutes'] ?? 0)
          .toDouble(),

      aiPriorityScore:
      (json['aiPriorityScore'] ?? 0).toDouble(),

      hospitalRating:
      (json['hospitalRating'] ?? 0).toDouble(),

      hospitalStatus: json['hospitalStatus'] ?? '',
      verificationStatus:
      json['verificationStatus'] ?? '',

      active: json['active'] ?? true,

      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : null,

      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : null,

    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "hospitalName": hospitalName,
      "hospitalType": hospitalType,
      "registrationNumber": registrationNumber,
      "licenseNumber": licenseNumber,
      "email": email,
      "phoneNumber": phoneNumber,
      "emergencyContact": emergencyContact,
      "address": address,
      "district": district,
      "city": city,
      "state": state,
      "pincode": pincode,
      "latitude": latitude,
      "longitude": longitude,
      "bloodBankAvailable": bloodBankAvailable,
      "emergencyAvailable": emergencyAvailable,
      "traumaCenter": traumaCenter,
      "icuAvailable": icuAvailable,
      "organDonationCenter": organDonationCenter,
      "acceptsEmergencyRequests":
      acceptsEmergencyRequests,
      "is24x7Available": is24x7Available,
      "totalBeds": totalBeds,
      "icuBeds": icuBeds,
      "bloodStorageCapacity":
      bloodStorageCapacity,
      "emergencyLevel": emergencyLevel,
      "totalBloodRequests":
      totalBloodRequests,
      "successfulMatches":
      successfulMatches,
      "averageResponseTimeMinutes":
      averageResponseTimeMinutes,
      "aiPriorityScore": aiPriorityScore,
      "hospitalRating": hospitalRating,
      "hospitalStatus": hospitalStatus,
      "verificationStatus":
      verificationStatus,
      "active": active,
      "createdAt": createdAt?.toIso8601String(),
      "updatedAt": updatedAt?.toIso8601String(),
    };
  }
}