class PatientModel {
  final int patientId;
  final String firstName;
  final String lastName;
  final String role;

  PatientModel({
    required this.patientId,
    required this.role,
    required this.firstName,
    required this.lastName,
  });
  factory PatientModel.fromJson(Map<String, dynamic> json) {
    return PatientModel(
      patientId: json['id'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      role: json['role'],
    );
  }
}
