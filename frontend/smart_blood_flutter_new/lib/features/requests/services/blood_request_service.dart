import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/blood_request_model.dart';

class BloodRequestService {

  // Change this IP when testing on a real phone
  //static const String baseUrl =
     // "http://127.0.0.1:8081/requests";
  //static const String baseUrl = "http://192.168.29.86:8081";
  static const String baseUrl = "http://localhost:8081";
 //static const String baseUrl = "http://192.168.13.28:8081";
  // ===============================
  // Create Blood Request
  // ===============================
  Future<bool> createBloodRequest(
      BloodRequestModel request) async {

    try {

      print("=================================");
      print("REQUEST URL");
      print("$baseUrl/save");

      print("REQUEST JSON");
      print(jsonEncode(request.toJson()));

      final response = await http.post(
        Uri.parse("$baseUrl/save"),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode(request.toJson()),
      );

      print("STATUS CODE : ${response.statusCode}");
      print("RESPONSE BODY : ${response.body}");

      return response.statusCode == 200 ||
          response.statusCode == 201;

    } catch (e) {

      print("EXCEPTION");
      print(e);

      return false;
    }
  }
  // Get All Requests
  // ===============================

  Future<List<BloodRequestModel>> getAllRequests() async {

    final response = await http.get(

      Uri.parse("$baseUrl/all"),

    );

    if (response.statusCode == 200) {

      List<dynamic> jsonData =
      jsonDecode(response.body);

      return jsonData

          .map(
            (e) => BloodRequestModel.fromJson(e),
      )

          .toList();

    } else {

      throw Exception(
        "Failed to load requests",
      );
    }
  }

  // ===============================
  // Get Request By ID
  // ===============================

  Future<BloodRequestModel> getRequestById(
      int id) async {

    final response = await http.get(

      Uri.parse("$baseUrl/$id"),

    );

    if (response.statusCode == 200) {

      return BloodRequestModel.fromJson(
        jsonDecode(response.body),
      );

    } else {

      throw Exception(
        "Request not found",
      );
    }
  }

  // ===============================
  // Delete Request
  // ===============================

  Future<bool> deleteRequest(
      int id) async {

    final response = await http.delete(

      Uri.parse("$baseUrl/$id"),

    );

    return response.statusCode == 200;
  }

  // ===============================
  // Update Status
  // ===============================

  Future<bool> updateStatus(
      int id,
      String status,
      ) async {

    final response = await http.put(

      Uri.parse(
          "$baseUrl/$id/status?status=$status"),

    );

    return response.statusCode == 200;
  }
}