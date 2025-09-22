import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:medcare_noobiezz/constant.dart';
import 'package:http/http.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UpdatePasswordService {
  Future<void> updatePassword(
      String oldPassword, String newPassword, BuildContext context) async {
    try {
      final token =
          (await SharedPreferences.getInstance()).getString("x-auth-token");
      final response = await put(Uri.parse("$baseUrl/patient/password/update"),
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
          body: jsonEncode(
              {"oldPassword": oldPassword, "newPassword": newPassword}));

      httpErrorHandle(
          response: response,
          context: context,
          onSuccess: () {
            showSnackbar(context, jsonDecode(response.body)["message"]);
            Navigator.of(context).pop();
          });
    } catch (e) {
      throw Exception('Failed to load data: $e');
    }
  }

  UpdatePasswordService._();
  static final UpdatePasswordService instance = UpdatePasswordService._();
}

void httpErrorHandle({
  required Response response,
  required BuildContext context,
  required VoidCallback onSuccess,
}) {
  switch (response.statusCode) {
    case 200:
      onSuccess();
      break;
    case 400:
      showSnackbar(context, jsonDecode(response.body)["message"]);
      break;
    case 500:
      showSnackbar(context, jsonDecode(response.body)["message"]);
      break;
    default:
      showSnackbar(context, response.body);
  }
}

void showSnackbar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text(message),
  ));
}
