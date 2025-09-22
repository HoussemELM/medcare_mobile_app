import 'package:flutter/material.dart';

class CurrentPartProvider with ChangeNotifier {
  int _currentPart = 0;

  int get currentPart => _currentPart;

  set currentPart(int value) {
    _currentPart = value;
    notifyListeners();
  }
}
