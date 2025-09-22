import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class AuthTextField extends StatelessWidget {
  const AuthTextField({
    super.key,
    required this.hint,
    required this.icon,
    required this.controller,
    required this.obsecure,
    required this.validator,
  });
  final String hint;
  final TextEditingController controller;
  final bool obsecure;
  final IconData icon;
  final String? Function(String?) validator;

  @override
  Widget build(BuildContext context) {
    Color c = Color(0xFFb6bcc5);
    Border b = context.locale.languageCode == "ar"
        ? Border(left: BorderSide(color: c))
        : Border(right: BorderSide(color: c));
    EdgeInsets m = context.locale.languageCode == "ar"
        ? EdgeInsets.only(left: 15, top: 2)
        : EdgeInsets.only(right: 15, top: 2);
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8),
      margin: EdgeInsets.symmetric(vertical: 5),
      width: MediaQuery.of(context).size.width * 0.8,
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: c),
            prefixIcon: Container(
              margin: m,
              padding: EdgeInsets.symmetric(horizontal: 6),
              decoration: BoxDecoration(border: b),
              child: Icon(
                icon,
                size: 24,
                color: Color(0xFF34485d),
              ),
            )),
        obscureText: obsecure,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        validator: validator,
      ),
    );
  }
}
// TextFormField(
//         style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
//         validator: validator,
//         obscureText: obsecure,
//         controller: controller,
//         decoration: InputDecoration(
//             focusedBorder: UnderlineInputBorder(
//               borderSide: BorderSide(
//                   strokeAlign: BorderSide.strokeAlignOutside, color: c),
//             ),
//             enabledBorder: UnderlineInputBorder(
//               borderSide: BorderSide(
//                   strokeAlign: BorderSide.strokeAlignOutside, color: c),
//             ),
//             filled: false,
//             
//             prefixIcon: Container(
//               margin: EdgeInsets.only(right: 15, top: 2, bottom: 2),
//               padding: EdgeInsets.only(right: 6),
//               decoration:
//                   BoxDecoration(border: Border(right: BorderSide(color: c))),
//               child: Icon(
//                 icon,
//                 size: 24,
//                 color: Color(0xFF34485d),
//               ),
//             )),
//         autovalidateMode: AutovalidateMode.onUserInteraction,
//       ),