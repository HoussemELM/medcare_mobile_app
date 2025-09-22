import 'dart:convert';
import 'package:medcare_noobiezz/constant.dart';
import 'package:medcare_noobiezz/models/appointment_model.dart';
import 'package:http/http.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppointmentService {
  Future<void> createAppointment(AppointmentModel value) async {
    try {
      final token =
          (await SharedPreferences.getInstance()).getString("x-auth-token");
      await post(Uri.parse('$baseUrl/appointment'),
          headers: <String, String>{
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json; charset=UTF-8',
          },
          body: jsonEncode(value.toMap));
    } catch (e) {
      throw Exception('Failed to create patient');
    }
  }

  Future<void> cancelAppointment(AppointmentModel value) async {
    try {
      final token =
          (await SharedPreferences.getInstance()).getString("x-auth-token");
      final response = await put(
        Uri.parse('$baseUrl/appointment/cancel'),
        headers: <String, String>{
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode({"appointmentId": value.appointmentId}),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to delete appointment: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to delete appointment: $e');
    }
  }

  Future<void> updateDate(AppointmentModel value, String date) async {
    try {
      final token =
          (await SharedPreferences.getInstance()).getString("x-auth-token");
      await put(
        Uri.parse("$baseUrl/appointment/patient/update"),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(
            {"appointmentId": value.appointmentId, "newAppointmentDate": date}),
      );
    } catch (e) {
      throw Exception('Failed to load data: $e');
    }
  }

  Future<List<AppointmentModel>> getAppointments() async {
    try {
      final token =
          (await SharedPreferences.getInstance()).getString("x-auth-token");
      final response =
          await get(Uri.parse("$baseUrl/appointment/get/all"), headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      });

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);

        final List data = responseData["data"] ?? [];
        final List<Map<String, dynamic>> d =
            data.map((e) => e as Map<String, dynamic>).toList();

        final List<AppointmentModel> userAppointments =
            List<AppointmentModel>.from(d.map((appointmentData) =>
                AppointmentModel.fromJson(appointmentData)));

        return userAppointments;
      } else {
        throw Exception('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load data: $e');
    }
  }

  AppointmentService._();
  static final AppointmentService instance = AppointmentService._();
}
