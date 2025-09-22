import 'package:flutter/material.dart';
import 'package:medcare_noobiezz/models/ticketService.dart';

class ServicesProvider with ChangeNotifier {
  List<TicketService> _services = [
    TicketService(
        serviceName: "Consultation",
        doctorName: "Doctor 1",
        blocNumber: "0",
        currentTicket: 0),
    TicketService(
        serviceName: "Radio",
        doctorName: "Doctor 2",
        blocNumber: "0",
        currentTicket: 0),
    TicketService(
        serviceName: "Test",
        doctorName: "Doctor 3",
        blocNumber: "0",
        currentTicket: 0),
    TicketService(
        serviceName: "Operation",
        doctorName: "Doctor 4",
        blocNumber: "0",
        currentTicket: 0),
  ];

  List<TicketService> get services => _services;

  void setServices(List<int> values) {
    _services = _services
        .asMap()
        .entries
        .map((e) => TicketService(
              serviceName: e.value.serviceName,
              doctorName: e.value.doctorName,
              blocNumber: e.value.blocNumber,
              currentTicket: values[e.key],
            ))
        .toList();
    notifyListeners();
  }
}
