import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/donor_profile_model.dart';

class DonorService {

 // static const String baseUrl =
      //"http://127.0.0.1:8081/donors";
  //static const String baseUrl = "http://192.168.29.86:8081";
 // static const String baseUrl = "http://192.168.13.28:8081";
  static const String baseUrl = 'http://localhost:8081';
  Future<List<DonorProfileModel>> getAllDonors() async {

    final response = await http.get(
      Uri.parse("$baseUrl/all"),
    );

    if (response.statusCode == 200) {

      List data = jsonDecode(response.body);

      return data
          .map((e) => DonorProfileModel.fromJson(e))
          .toList();

    } else {

      throw Exception("Failed to load donors");

    }
  }
}
