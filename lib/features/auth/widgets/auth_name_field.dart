import 'package:flutter/material.dart';

class AuthNameField extends StatelessWidget {
  const AuthNameField(
      {super.key,
      required this.hint,
      required this.controller,
      required this.obsecure});
  final String hint;
  final TextEditingController controller;
  final bool obsecure;

  @override
  Widget build(BuildContext context) {
    Color c = Color(0xFFb6bcc5);
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
        controller: controller,
        obscureText: obsecure,
        decoration: InputDecoration(
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(
                strokeAlign: BorderSide.strokeAlignOutside, color: c),
          ),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(
                strokeAlign: BorderSide.strokeAlignOutside, color: c),
          ),
          filled: false,
          hintText: hint,
          hintStyle: TextStyle(color: c),
        ),
      ),
    );
  }
}
