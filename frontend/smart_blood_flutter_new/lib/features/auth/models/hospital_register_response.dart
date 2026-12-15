class HospitalRegisterResponse {
  // ==========================================
  // Hospital Information
  // ==========================================

  final int id;

  final String hospitalName;

  final String hospitalType;


  // ==========================================
  // Contact Information
  // ==========================================

  final String email;

  final String phoneNumber;


  // ==========================================
  // Location Information
  // ==========================================

  final String city;

  final String district;

  final String state;


  // ==========================================
  // Status Information
  // ==========================================

  final String hospitalStatus;

  final String verificationStatus;


  // ==========================================
  // Response Message
  // ==========================================

  final String message;


  // ==========================================
  // Constructor
  // ==========================================

  const HospitalRegisterResponse({
    required this.id,
    required this.hospitalName,
    required this.hospitalType,
    required this.email,
    required this.phoneNumber,
    required this.city,
    required this.district,
    required this.state,
    required this.hospitalStatus,
    required this.verificationStatus,
    required this.message,
  });


  // ==========================================
  // JSON → Model
  // ==========================================

  factory HospitalRegisterResponse.fromJson(
      Map<String, dynamic> json,
      ) {
    return HospitalRegisterResponse(
      id: json["id"] ?? 0,

      hospitalName:
      json["hospitalName"] ?? "",

      hospitalType:
      json["hospitalType"] ?? "",

      email:
      json["email"] ?? "",

      phoneNumber:
      json["phoneNumber"] ?? "",

      city:
      json["city"] ?? "",

      district:
      json["district"] ?? "",

      state:
      json["state"] ?? "",

      hospitalStatus:
      json["hospitalStatus"] ?? "",

      verificationStatus:
      json["verificationStatus"] ?? "",

      message:
      json["message"] ?? "",
    );
  }
}