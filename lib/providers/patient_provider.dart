import 'package:flutter/material.dart';
import 'package:medcare_noobiezz/models/patient_model.dart';

class PatientProvider with ChangeNotifier {
  PatientModel? _patient;

  PatientModel? get patient => _patient;

  set setPatient(PatientModel value) {
    _patient = value;
    notifyListeners();
  }
}
