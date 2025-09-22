class TicketService {
  String serviceName, doctorName, blocNumber;
  int currentTicket;
  TicketService(
      {required this.serviceName,
      required this.doctorName,
      required this.blocNumber,
      required this.currentTicket});
  void setTicket(int data) {
    this.currentTicket = data;
  }
}
