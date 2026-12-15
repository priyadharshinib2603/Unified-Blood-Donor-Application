class HospitalRegisterRequest {
  // ==========================================
  // Basic Hospital Information
  // ==========================================

  final String hospitalName;
  final String hospitalType;
  final String licenseNumber;

  // ==========================================
  // Contact Information
  // ==========================================

  final String email;
  final String phoneNumber;
  final String emergencyContact;

  // ==========================================
  // Address Information
  // ==========================================

  final String address;
  final String district;
  final String city;
  final String state;
  final String pincode;

  // ==========================================
  // GPS Location Information
  // ==========================================

  final double latitude;
  final double longitude;

  // ==========================================
  // Hospital Facilities
  // ==========================================

  final bool traumaCenter;
  final bool icuAvailable;
  final bool organDonationCenter;
  final bool acceptsEmergencyRequests;
  final bool is24x7Available;

  // ==========================================
  // Capacity Information
  // ==========================================

  final int totalBeds;
  final int icuBeds;

  // ==========================================
  // Authentication Information
  // ==========================================

  final String password;
  final String confirmPassword;

  // ==========================================
  // Constructor
  // ==========================================

  const HospitalRegisterRequest({
    required this.hospitalName,
    required this.hospitalType,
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
    required this.traumaCenter,
    required this.icuAvailable,
    required this.organDonationCenter,
    required this.acceptsEmergencyRequests,
    required this.is24x7Available,
    required this.totalBeds,
    required this.icuBeds,
    required this.password,
    required this.confirmPassword,
  });

  // ==========================================
  // Convert Model to JSON
  // ==========================================

  Map<String, dynamic> toJson() {
    return {
      // ------------------------------------------
      // Basic Hospital Information
      // ------------------------------------------

      "hospitalName": hospitalName,
      "hospitalType": hospitalType,
      "licenseNumber": licenseNumber,

      // ------------------------------------------
      // Contact Information
      // ------------------------------------------

      "email": email,
      "phoneNumber": phoneNumber,
      "emergencyContact": emergencyContact,

      // ------------------------------------------
      // Address Information
      // ------------------------------------------

      "address": address,
      "district": district,
      "city": city,
      "state": state,
      "pincode": pincode,

      // ------------------------------------------
      // GPS Location Information
      // ------------------------------------------

      "latitude": latitude,
      "longitude": longitude,

      // ------------------------------------------
      // Hospital Facilities
      // ------------------------------------------

      "traumaCenter": traumaCenter,
      "icuAvailable": icuAvailable,
      "organDonationCenter": organDonationCenter,
      "acceptsEmergencyRequests": acceptsEmergencyRequests,
      "is24x7Available": is24x7Available,

      // ------------------------------------------
      // Capacity Information
      // ------------------------------------------

      "totalBeds": totalBeds,
      "icuBeds": icuBeds,

      // ------------------------------------------
      // Authentication Information
      // ------------------------------------------

      "password": password,
      "confirmPassword": confirmPassword,
    };
  }
}