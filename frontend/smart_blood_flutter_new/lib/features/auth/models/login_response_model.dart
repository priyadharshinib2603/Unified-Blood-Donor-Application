class LoginResponseModel {
  // ==========================================
  // JWT Token
  // ==========================================

  final String token;

  // ==========================================
  // User Email
  // ==========================================

  final String email;

  // ==========================================
  // User Role
  // ==========================================

  final String role;

  // ==========================================
  // Response Message
  // ==========================================

  final String message;

  // ==========================================
  // Constructor
  // ==========================================

  const LoginResponseModel({
    required this.token,
    required this.email,
    required this.role,
    required this.message,
  });

  // ==========================================
  // JSON → Model
  // ==========================================

  factory LoginResponseModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return LoginResponseModel(
      token: json["token"] ?? "",
      email: json["email"] ?? "",
      role: json["role"] ?? "",
      message: json["message"] ?? "",
    );
  }
}