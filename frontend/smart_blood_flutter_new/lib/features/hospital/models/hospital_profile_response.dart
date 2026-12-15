  class HospitalProfileResponse {
    // ==========================================
    // Primary Information
    // ==========================================
  
    final int id;
  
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
    // Status Information
    // ==========================================
  
    final String hospitalStatus;
    final String verificationStatus;
    final bool active;
  
    // ==========================================
    // Constructor
    // ==========================================
  
    const HospitalProfileResponse({
      required this.id,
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
      required this.hospitalStatus,
      required this.verificationStatus,
      required this.active,
    });
  
    // ==========================================
    // JSON -> HospitalProfileResponse
    // ==========================================
  
    factory HospitalProfileResponse.fromJson(
        Map<String, dynamic> json,
        ) {
      return HospitalProfileResponse(
        // ==========================================
        // Primary Information
        // ==========================================
  
        id: _parseInt(json["id"]),
  
        // ==========================================
        // Basic Hospital Information
        // ==========================================
  
        hospitalName:
        json["hospitalName"]?.toString() ?? "",
  
        hospitalType:
        json["hospitalType"]?.toString() ?? "",
  
        licenseNumber:
        json["licenseNumber"]?.toString() ?? "",
  
        // ==========================================
        // Contact Information
        // ==========================================
  
        email:
        json["email"]?.toString() ?? "",
  
        phoneNumber:
        json["phoneNumber"]?.toString() ?? "",
  
        emergencyContact:
        json["emergencyContact"]?.toString() ?? "",
  
        // ==========================================
        // Address Information
        // ==========================================
  
        address:
        json["address"]?.toString() ?? "",
  
        district:
        json["district"]?.toString() ?? "",
  
        city:
        json["city"]?.toString() ?? "",
  
        state:
        json["state"]?.toString() ?? "",
  
        pincode:
        json["pincode"]?.toString() ?? "",
  
        // ==========================================
        // GPS Location Information
        // ==========================================
  
        latitude:
        _parseDouble(json["latitude"]),
  
        longitude:
        _parseDouble(json["longitude"]),
  
        // ==========================================
        // Hospital Facilities
        // ==========================================
  
        traumaCenter:
        _parseBool(json["traumaCenter"]),
  
        icuAvailable:
        _parseBool(json["icuAvailable"]),
  
        organDonationCenter:
        _parseBool(json["organDonationCenter"]),
  
        acceptsEmergencyRequests:
        _parseBool(
          json["acceptsEmergencyRequests"],
        ),
  
        is24x7Available:
        _parseBool(
          json["is24x7Available"],
        ),
  
        // ==========================================
        // Capacity Information
        // ==========================================
  
        totalBeds:
        _parseInt(json["totalBeds"]),
  
        icuBeds:
        _parseInt(json["icuBeds"]),
  
        // ==========================================
        // Status Information
        // ==========================================
  
        hospitalStatus:
        json["hospitalStatus"]?.toString() ?? "",
  
        verificationStatus:
        json["verificationStatus"]?.toString() ?? "",
  
        active:
        _parseBool(json["active"]),
      );
    }
  
    // ==========================================
    // Helper - Parse Integer
    // ==========================================
  
    static int _parseInt(dynamic value) {
      if (value == null) {
        return 0;
      }
  
      if (value is int) {
        return value;
      }
  
      if (value is double) {
        return value.toInt();
      }
  
      return int.tryParse(
        value.toString(),
      ) ??
          0;
    }
  
    // ==========================================
    // Helper - Parse Double
    // ==========================================
  
    static double _parseDouble(dynamic value) {
      if (value == null) {
        return 0.0;
      }
  
      if (value is double) {
        return value;
      }
  
      if (value is int) {
        return value.toDouble();
      }
  
      return double.tryParse(
        value.toString(),
      ) ??
          0.0;
    }
  
    // ==========================================
    // Helper - Parse Boolean
    // ==========================================
  
    static bool _parseBool(dynamic value) {
      if (value == null) {
        return false;
      }
  
      if (value is bool) {
        return value;
      }
  
      if (value is String) {
        return value.toLowerCase() == "true";
      }
  
      if (value is int) {
        return value == 1;
      }
  
      return false;
    }
  }