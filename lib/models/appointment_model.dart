import 'package:medcare_noobiezz/models/status_enum.dart';
import 'package:intl/intl.dart';

Status statusType(String v) {
  switch (v) {
    case "Upcoming":
      return Status.upcoming;
    case "Completed":
      return Status.completed;
    case "Canceled":
      return Status.cancelled;
    case "Inreview":
      return Status.inreview;

    default:
      return Status.upcoming;
  }
}

class AppointmentModel {
  final int appointmentId, patientId;
  final String serviceType;
  final Status status;
  final DateTime appointementDate;
  int price;

  AppointmentModel(
      {required this.appointmentId,
      required this.patientId,
      required this.serviceType,
      required this.status,
      required this.appointementDate,
      required this.price});
  factory AppointmentModel.fromJson(Map<String, dynamic> jsonData) {
    String statusS = jsonData["status"] as String;
    String date = jsonData["appointmentDateTime"] as String;
    DateTime dateTime = DateTime.parse(date);
    return AppointmentModel(
        appointmentId: jsonData["appointmentId"],
        patientId: jsonData["patientId"],
        serviceType: jsonData["serviceType"],
        status: statusType(statusS),
        appointementDate: dateTime,
        price: jsonData["price"]);
  }
  Map<String, dynamic> get toMap {
    return {
      "serviceType": serviceType,
      "appointementDate": DateFormat("yyyy-MM-dd").format(appointementDate),
      "price": price
    };
  }
}
