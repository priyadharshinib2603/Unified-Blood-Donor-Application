class DonorRegisterResponse {
  final int donorId;
  final String fullName;
  final String email;
  final String message;

  DonorRegisterResponse({
    required this.donorId,
    required this.fullName,
    required this.email,
    required this.message,
  });

  factory DonorRegisterResponse.fromJson(
      Map<String, dynamic> json) {
    return DonorRegisterResponse(
      donorId: json["donorId"],
      fullName: json["fullName"],
      email: json["email"],
      message: json["message"],
    );
  }
}