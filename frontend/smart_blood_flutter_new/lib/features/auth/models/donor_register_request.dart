class DonorRegisterRequest {
  final String fullName;
  final String email;
  final String phoneNumber;
  final String gender;
  final String bloodGroup;
  final String dateOfBirth;
  final double weight;
  final String? lastDonationDate;
  final bool available;
  final String state;
  final String district;
  final String city;
  final String pincode;
  final double latitude;
  final double longitude;
  final String password;
  final String confirmPassword;

  DonorRegisterRequest({
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.gender,
    required this.bloodGroup,
    required this.dateOfBirth,
    required this.weight,
    this.lastDonationDate,
    required this.available,
    required this.state,
    required this.district,
    required this.city,
    required this.pincode,
    required this.latitude,
    required this.longitude,
    required this.password,
    required this.confirmPassword,
  });

  Map<String, dynamic> toJson() {
    return {
      "fullName": fullName,
      "email": email,
      "phoneNumber": phoneNumber,
      "gender": gender,
      "bloodGroup": bloodGroup,
      "dateOfBirth": dateOfBirth,
      "weight": weight,
      "lastDonationDate": lastDonationDate,
      "available": available,
      "state": state,
      "district": district,
      "city": city,
      "pincode": pincode,
      "latitude": latitude,
      "longitude": longitude,
      "password": password,
      "confirmPassword": confirmPassword,
    };
  }
}