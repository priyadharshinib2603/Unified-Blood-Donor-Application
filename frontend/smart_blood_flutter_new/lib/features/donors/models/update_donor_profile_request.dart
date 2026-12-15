class UpdateDonorProfileRequest {
  final String fullName;
  final String phoneNumber;

  final String city;
  final String district;
  final String state;
  final String pincode;

  final double weight;
  final double hemoglobinLevel;

  final bool available;

  final double latitude;
  final double longitude;

  UpdateDonorProfileRequest({
    required this.fullName,
    required this.phoneNumber,
    required this.city,
    required this.district,
    required this.state,
    required this.pincode,
    required this.weight,
    required this.hemoglobinLevel,
    required this.available,
    required this.latitude,
    required this.longitude,
  });

  Map<String, dynamic> toJson() {
    return {
      "fullName": fullName,
      "phoneNumber": phoneNumber,
      "city": city,
      "district": district,
      "state": state,
      "pincode": pincode,
      "weight": weight,
      "hemoglobinLevel": hemoglobinLevel,
      "available": available,
      "latitude": latitude,
      "longitude": longitude,
    };
  }

  factory UpdateDonorProfileRequest.fromJson(
      Map<String, dynamic> json) {
    return UpdateDonorProfileRequest(
      fullName: json["fullName"] ?? "",
      phoneNumber: json["phoneNumber"] ?? "",
      city: json["city"] ?? "",
      district: json["district"] ?? "",
      state: json["state"] ?? "",
      pincode: json["pincode"] ?? "",
      weight: (json["weight"] ?? 0).toDouble(),
      hemoglobinLevel:
      (json["hemoglobinLevel"] ?? 0).toDouble(),
      available: json["available"] ?? false,
      latitude: (json["latitude"] ?? 0).toDouble(),
      longitude: (json["longitude"] ?? 0).toDouble(),
    );
  }

  UpdateDonorProfileRequest copyWith({
    String? fullName,
    String? phoneNumber,
    String? city,
    String? district,
    String? state,
    String? pincode,
    double? weight,
    double? hemoglobinLevel,
    bool? available,
    double? latitude,
    double? longitude,
  }) {
    return UpdateDonorProfileRequest(
      fullName: fullName ?? this.fullName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      city: city ?? this.city,
      district: district ?? this.district,
      state: state ?? this.state,
      pincode: pincode ?? this.pincode,
      weight: weight ?? this.weight,
      hemoglobinLevel:
      hemoglobinLevel ?? this.hemoglobinLevel,
      available: available ?? this.available,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}