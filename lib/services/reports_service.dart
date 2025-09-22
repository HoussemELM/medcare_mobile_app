import 'dart:convert';

import 'package:medcare_noobiezz/constant.dart';
import 'package:medcare_noobiezz/models/report_model.dart';
import 'package:http/http.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ReportsService {
  Future<ReportModel> getReport(int appointmentId) async {
    try {
      final token =
          (await SharedPreferences.getInstance()).getString("x-auth-token");
      final response = await get(
          Uri.parse("$baseUrl/report/patient/appointment/$appointmentId"),
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          });

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);

        final ReportModel userRepport =
            ReportModel.fromJson(responseData["data"][0]);

        return userRepport;
      } else {
        throw Exception('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load data: $e');
    }
  }

  ReportsService._();
  static final ReportsService instance = ReportsService._();
}
