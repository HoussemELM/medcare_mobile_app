import 'package:flutter/foundation.dart';
import 'package:medcare_noobiezz/services/queue_service.dart';

class UserTicketProvider extends ChangeNotifier {
  Data? _userTicket;
  Data? get userTicket => _userTicket;
  void setTicket(Data? data) {
    if (data == null) {
      _userTicket = null;
    } else {
      _userTicket = data;
    }
    notifyListeners();
  }
}
