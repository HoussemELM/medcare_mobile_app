import 'package:flutter/material.dart';

class CountersProvider with ChangeNotifier {
  List<int> _counters = [0, 0, 0, 0];

  List<int> get counters => _counters;

  void setCounters(List<int> lengths) {
    _counters = lengths;

    notifyListeners();
  }
}
