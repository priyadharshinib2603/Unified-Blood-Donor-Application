class DonorProfileModel {
  final int id;
  final String fullName;
  final String email;
  final String phoneNumber;
  final String bloodGroup;
  final int age;
  final String gender;

  final String city;
  final String district;
  final String state;
  final String pincode;

  final double weight;
  final double hemoglobinLevel;

  final bool eligible;
  final String? eligibilityReason;

  final bool available;

  final int totalDonations;
  final int successfulDonations;
  final DateTime? lastDonationDate;

  final double reliabilityScore;

  final double responseRate;
  DonorProfileModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.bloodGroup,
    required this.age,
    required this.gender,
    required this.city,
    required this.district,
    required this.state,
    required this.pincode,
    required this.weight,
    required this.hemoglobinLevel,
    required this.eligible,
    this.eligibilityReason,
    required this.available,
    required this.totalDonations,
    required this.successfulDonations,
    required this.lastDonationDate,
    required this.reliabilityScore,
    required this.responseRate,
  });

  factory DonorProfileModel.fromJson(Map<String, dynamic> json) {
    return DonorProfileModel(
      id: json["id"] ?? 0,
      fullName: json["fullName"] ?? "",
      email: json["email"] ?? "",
      phoneNumber: json["phoneNumber"] ?? "",
      bloodGroup: json["bloodGroup"] ?? "",
      age: json["age"] ?? 0,
      gender: json["gender"] ?? "",
      city: json["city"] ?? "",
      district: json["district"] ?? "",
      state: json["state"] ?? "",
      pincode: json["pincode"] ?? "",
      weight: (json["weight"] ?? 0).toDouble(),
      hemoglobinLevel: (json["hemoglobinLevel"] ?? 0).toDouble(),
      eligible: json["eligible"] ?? false,
      eligibilityReason: json["eligibilityReason"],
      available: json["available"] ?? false,
      totalDonations: json["totalDonations"] ?? 0,
      successfulDonations: json["successfulDonations"] ?? 0,
      lastDonationDate: json["lastDonationDate"] != null
          ? DateTime.parse(json["lastDonationDate"])
          : null,

      reliabilityScore:
      (json["reliabilityScore"] ?? 0).toDouble(),

      responseRate:
      (json["responseRate"] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "fullName": fullName,
      "email": email,
      "phoneNumber": phoneNumber,
      "bloodGroup": bloodGroup,
      "age": age,
      "gender": gender,
      "city": city,
      "district": district,
      "state": state,
      "pincode": pincode,
      "weight": weight,
      "hemoglobinLevel": hemoglobinLevel,
      "eligible": eligible,
      "eligibilityReason": eligibilityReason,
      "available": available,
      "totalDonations": totalDonations,
      "successfulDonations": successfulDonations,
      "lastDonationDate":
      lastDonationDate?.toIso8601String(),

      "reliabilityScore": reliabilityScore,

      "responseRate": responseRate,
    };
  }
}