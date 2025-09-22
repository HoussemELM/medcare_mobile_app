import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:medcare_noobiezz/constant.dart';
import 'package:medcare_noobiezz/main.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class LoginService {
  Future<void> loginUser(
      {required BuildContext context,
      required String phoneNumber,
      required String password}) async {
    try {
      http.Response response = await http.post(
        Uri.parse("$baseUrl/login"),
        body: jsonEncode({"phone": phoneNumber, "password": password}),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      httpErrorHandle(
          response: response,
          context: context,
          onSuccess: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            await prefs.setString(
                'x-auth-token', jsonDecode(response.body)['token']);
            Navigator.of(context)
                .pushReplacement(MaterialPageRoute(builder: (context) {
              return MyApp();
            }));
          });
    } catch (e) {
      showSnackbar(context, e.toString());
    }
  }
}

class RegisterService {
  Future<void> registerUser(
      {required BuildContext context,
      required String phoneNumber,
      required String firstName,
      required String lastName,
      required String dateOfBirth,
      required String password}) async {
    try {
      http.Response response = await http.post(
        Uri.parse("$baseUrl/register"),
        body: jsonEncode({
          "phone": phoneNumber,
          "firstName": firstName,
          "age": dateOfBirth,
          "lastName": lastName,
          "password": password,
        }),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );
      print(response.body);

      httpErrorHandle(
          response: response,
          context: context,
          onSuccess: () async {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => MyApp()),
              (Route<dynamic> route) => false,
            );
          });
    } catch (e) {
      showSnackbar(context, e.toString());
    }
  }
}

void httpErrorHandle({
  required http.Response response,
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

void logout() async {
  final pref = await SharedPreferences.getInstance();
  pref.remove("x-auth-token");
}
