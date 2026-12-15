import 'package:flutter/foundation.dart';

class BloodBankRegisterRequest {
  final String bloodBankName;
  final String bloodBankType;
  final String licenseNumber;

  final String email;
  final String phoneNumber;
  final String? emergencyContact;

  final String address;
  final String district;
  final String city;
  final String state;
  final String pincode;

  final double latitude;
  final double longitude;

  final bool componentSeparationAvailable;
  final bool is24x7Available;

  final String? registrationNumber;

  final int totalStorageCapacity;

  final String password;
  final String confirmPassword;

  BloodBankRegisterRequest({
    required this.bloodBankName,
    required this.bloodBankType,
    required this.licenseNumber,
    required this.email,
    required this.phoneNumber,
    this.emergencyContact,
    required this.address,
    required this.district,
    required this.city,
    required this.state,
    required this.pincode,
    required this.latitude,
    required this.longitude,
    this.componentSeparationAvailable = true,
    this.is24x7Available = true,
    this.registrationNumber,
    this.totalStorageCapacity = 0,
    required this.password,
    required this.confirmPassword,
  });

  Map<String, dynamic> toJson() {
    return {
      "bloodBankName": bloodBankName,
      "bloodBankType": bloodBankType,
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

      "componentSeparationAvailable":
      componentSeparationAvailable,

      "is24x7Available":
      is24x7Available,

      "registrationNumber":
      registrationNumber,

      "totalStorageCapacity":
      totalStorageCapacity,

      "password": password,
      "confirmPassword": confirmPassword,
    };
  }
}