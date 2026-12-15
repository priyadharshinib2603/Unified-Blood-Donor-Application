import 'dart:convert';

import 'package:http/http.dart' as http;

import 'package:smart_blood_flutter_new/features/auth/models/donor_register_request.dart';

class DonorApiService {
  //static const String baseUrl =
    //  "http://127.0.0.1:8081/api/donors";
  //static const String baseUrl = "http://192.168.29.86:8081";
 static const String baseUrl = "http://localhost:8081";
  Future<bool> registerDonor(DonorRegisterRequest donor) async {
    try {
      final body = donor.toJson();

      print("========================================");
      print("DONOR REGISTRATION REQUEST");
      print("========================================");
      print(jsonEncode(body));

      final response = await http.post(
        Uri.parse("$baseUrl/register"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode(body),
      );

      print("========================================");
      print("STATUS CODE : ${response.statusCode}");
      print("RESPONSE BODY:");
      print(response.body);
      print("========================================");

      switch (response.statusCode) {
        case 200:
        case 201:
          return true;

        case 400:
          throw Exception(
            "Invalid registration details.\n${response.body}",
          );

        case 401:
          throw Exception(
            "Unauthorized request.",
          );

        case 403:
          throw Exception(
            "Access denied.",
          );

        case 404:
          throw Exception(
            "Registration API not found.",
          );

        case 409:
          throw Exception(
            "Email or phone number is already registered.",
          );

        case 500:
          throw Exception(
            "Internal Server Error.\n${response.body}",
          );

        default:
          throw Exception(
            "Registration failed.\nStatus: ${response.statusCode}\n${response.body}",
          );
      }
    } on http.ClientException catch (e) {
      print("HTTP Client Exception");
      print(e);

      throw Exception(
        "Unable to connect to the server.\nPlease check your network connection.",
      );
    } catch (e) {
      print("Registration Exception");
      print(e);

      rethrow;
    }
  }
}