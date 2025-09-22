import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

AppBar appointmentAppBar(BuildContext context) {
  return AppBar(
    backgroundColor: Theme.of(context).colorScheme.surface,
    title: Text(
      "Appointment Schedule",
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    ).tr(),
    automaticallyImplyLeading: true,
    centerTitle: true,
  );
}
