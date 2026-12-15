import 'dart:convert';

import 'package:http/http.dart' as http;

import '../storage/secure_storage_service.dart';

class ApiClient {
  ApiClient._();

  static final ApiClient instance = ApiClient._();

  // ==========================================
  // Backend Base URL
  // ==========================================

  // For Android emulator:
  static const String baseUrl = "http://localhost:8081";

  // For physical Android device connected
  // through the same Wi-Fi network:
  //static const String baseUrl =
      //"http://192.168.29.86:8081";

  // ==========================================
  // Request Timeout
  // ==========================================

  static const Duration requestTimeout =
  Duration(seconds: 30);

  // ==========================================
  // Headers
  // ==========================================

  Future<Map<String, String>> _headers({
    bool authenticated = false,
  }) async {
    final headers = <String, String>{
      "Content-Type": "application/json",
      "Accept": "application/json",
    };

    // ------------------------------------------
    // JWT Authentication
    // ------------------------------------------

    if (authenticated) {
      final token =
      await SecureStorageService.instance.getToken();

      if (token != null && token.isNotEmpty) {
        headers["Authorization"] =
        "Bearer $token";
      }
    }

    return headers;
  }

  // ==========================================
  // GET
  // ==========================================

  Future<http.Response> get(
      String endpoint, {
        bool authenticated = false,
        Map<String, String>? queryParameters,
      }) async {

    // ------------------------------------------
    // Build URI
    // ------------------------------------------

    final uri = Uri.parse(
      "$baseUrl$endpoint",
    ).replace(
      queryParameters: queryParameters,
    );

    print("==========================================");
    print("HTTP GET");
    print("URL: $uri");
    print("==========================================");

    try {
      final response = await http
          .get(
        uri,
        headers: await _headers(
          authenticated: authenticated,
        ),
      )
          .timeout(requestTimeout);

      _logResponse(response);

      return response;

    } catch (e) {

      print("GET REQUEST ERROR: $e");

      rethrow;
    }
  }

  // ==========================================
  // POST
  // ==========================================

  Future<http.Response> post(
      String endpoint,
      Map<String, dynamic> body, {
        bool authenticated = false,
      }) async {
    final uri = Uri.parse(
      "$baseUrl$endpoint",
    );

    final headers = await _headers(
      authenticated: authenticated,
    );

    print("==========================================");
    print("HTTP POST");
    print("URL: $uri");
    print("REQUEST BODY:");
    print(jsonEncode(body));
    print("==========================================");

    try {
      final response = await http
          .post(
        uri,
        headers: headers,
        body: jsonEncode(body),
      )
          .timeout(requestTimeout);

      _logResponse(response);

      return response;
    } catch (e) {
      print("POST REQUEST ERROR: $e");
      rethrow;
    }
  }

  // ==========================================
  // PUT
  // ==========================================

  Future<http.Response> put(
      String endpoint,
      Map<String, dynamic> body, {
        bool authenticated = false,
      }) async {
    final uri = Uri.parse(
      "$baseUrl$endpoint",
    );

    print("==========================================");
    print("HTTP PUT");
    print("URL: $uri");
    print("REQUEST BODY:");
    print(jsonEncode(body));
    print("==========================================");

    try {
      final response = await http
          .put(
        uri,
        headers: await _headers(
          authenticated: authenticated,
        ),
        body: jsonEncode(body),
      )
          .timeout(requestTimeout);

      _logResponse(response);

      return response;
    } catch (e) {
      print("PUT REQUEST ERROR: $e");
      rethrow;
    }
  }

  // ==========================================
  // PATCH
  // ==========================================

  Future<http.Response> patch(
      String endpoint,
      Map<String, dynamic> body, {
        bool authenticated = false,
      }) async {
    final uri = Uri.parse(
      "$baseUrl$endpoint",
    );

    print("==========================================");
    print("HTTP PATCH");
    print("URL: $uri");
    print("REQUEST BODY:");
    print(jsonEncode(body));
    print("==========================================");

    try {
      final response = await http
          .patch(
        uri,
        headers: await _headers(
          authenticated: authenticated,
        ),
        body: jsonEncode(body),
      )
          .timeout(requestTimeout);

      _logResponse(response);

      return response;
    } catch (e) {
      print("PATCH REQUEST ERROR: $e");
      rethrow;
    }
  }

  // ==========================================
  // DELETE
  // ==========================================

  Future<http.Response> delete(
      String endpoint, {
        bool authenticated = false,
      }) async {
    final uri = Uri.parse(
      "$baseUrl$endpoint",
    );

    print("==========================================");
    print("HTTP DELETE");
    print("URL: $uri");
    print("==========================================");

    try {
      final response = await http
          .delete(
        uri,
        headers: await _headers(
          authenticated: authenticated,
        ),
      )
          .timeout(requestTimeout);

      _logResponse(response);

      return response;
    } catch (e) {
      print("DELETE REQUEST ERROR: $e");
      rethrow;
    }
  }

  // ==========================================
  // Response Logging
  // ==========================================

  void _logResponse(http.Response response) {
    print("==========================================");
    print("HTTP RESPONSE");
    print("STATUS CODE: ${response.statusCode}");
    print("RESPONSE BODY:");
    print(response.body);
    print("==========================================");
  }
}