import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:medcare_noobiezz/features/appointments/service/appointment_service.dart';
import 'package:medcare_noobiezz/models/appointment_model.dart';
import 'package:intl/intl.dart';

class CardDialog extends StatefulWidget {
  const CardDialog(
      {super.key, required this.appointment, required this.refresh});
  final AppointmentModel appointment;
  final void Function() refresh;
  @override
  State<CardDialog> createState() => _CardDialogState();
}

class _CardDialogState extends State<CardDialog> {
  DateTime? selectedDate;
  Color fontColor = Color(0xFF344A3E);
  final _appointmentService = AppointmentService.instance;
  void reschedule() async {
    await _appointmentService.updateDate(
        widget.appointment, DateFormat("yyyy-MM-dd").format(selectedDate!));
    widget.refresh();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Select a Date").tr(),
      content: Container(
        alignment: Alignment.topCenter,
        height: MediaQuery.sizeOf(context).height * 0.3,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              margin: const EdgeInsets.all(5),
              alignment: Alignment.center,
              child: Text(
                selectedDate == null
                    ? "--/--/----"
                    : DateFormat("dd/MM/yyyy").format(selectedDate!),
                style: TextStyle(
                    color: fontColor,
                    fontWeight: FontWeight.w500,
                    fontSize: 20),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            TextButton(
                style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(Colors.white)),
                onPressed: () async {
                  showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime.now(),
                          lastDate: DateTime(3000))
                      .then((value) {
                    setState(() {
                      if (value != null) {
                        selectedDate = value;
                      }
                    });
                  });
                },
                child: const Text(
                  "Select a Date",
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 17,
                      fontWeight: FontWeight.w500),
                ).tr()),
          ],
        ),
      ),
      actions: <Widget>[
        ElevatedButton(
            onPressed: () {
              reschedule();
              Navigator.pop(context);
            },
            child: Text("Date Update").tr()),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text("Close").tr(),
        ),
      ],
    );
  }
}
