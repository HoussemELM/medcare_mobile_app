import 'dart:convert';

import 'package:medcare_noobiezz/constant.dart';
import 'package:medcare_noobiezz/models/patient_model.dart';
import 'package:http/http.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PatientService {
  Future<PatientModel> getPatient() async {
    try {
      final token =
          (await SharedPreferences.getInstance()).getString("x-auth-token");
      final response = await get(Uri.parse("$baseUrl/user"), headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      });

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);

        final PatientModel patient =
            PatientModel.fromJson(responseData["data"]);

        return patient;
      } else {
        throw Exception('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load data: $e');
    }
  }

  PatientService._();
  static final PatientService instance = PatientService._();
}
