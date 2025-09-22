import 'package:flutter/material.dart';

class CardButton extends StatelessWidget {
  const CardButton(
      {super.key,
      required this.text,
      required this.textColor,
      required this.bgColor,
      required this.side,
      required this.hPadding,
      required this.onPressed});
  final Color textColor;
  final Color bgColor;
  final String text;
  final BorderSide side;
  final double hPadding;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
            side: side,
          ),
        ),
        backgroundColor: MaterialStateProperty.all(bgColor),
        padding: MaterialStateProperty.all(
          EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.05,
            vertical: MediaQuery.of(context).size.width * 0.03,
          ),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
