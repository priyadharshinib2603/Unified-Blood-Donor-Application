import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  SecureStorageService._();

  static final SecureStorageService instance = SecureStorageService._();

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  static const String _tokenKey = 'jwt_token';
  static const String _emailKey = 'user_email';
  static const String _roleKey = 'user_role';

  // ==========================
  // Token
  // ==========================

  Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }

  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  Future<void> clearToken() async {
    await _storage.delete(key: _tokenKey);
  }

  // ==========================
  // Email
  // ==========================

  Future<void> saveEmail(String email) async {
    await _storage.write(key: _emailKey, value: email);
  }

  Future<String?> getEmail() async {
    return await _storage.read(key: _emailKey);
  }

  Future<void> clearEmail() async {
    await _storage.delete(key: _emailKey);
  }

  // ==========================
  // Role
  // ==========================

  Future<void> saveRole(String role) async {
    await _storage.write(key: _roleKey, value: role);
  }

  Future<String?> getRole() async {
    return await _storage.read(key: _roleKey);
  }

  Future<void> clearRole() async {
    await _storage.delete(key: _roleKey);
  }

  // ==========================
  // Clear Complete Session
  // ==========================

  Future<void> clearSession() async {
    await _storage.deleteAll();
  }
}