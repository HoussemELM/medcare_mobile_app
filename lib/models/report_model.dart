class ReportModel {
  final int reportId, doctorId, appointmentId, patientId;
  final String description;
  final double cost;
  final DateTime date;

  ReportModel({
    required this.appointmentId,
    required this.reportId,
    required this.date,
    required this.doctorId,
    required this.description,
    required this.patientId,
    required this.cost,
  });

  factory ReportModel.fromJson(Map<String, dynamic> json) {
    return ReportModel(
      reportId: json['reportId'] ?? 0,
      doctorId: json['doctorId'] ?? 0,
      appointmentId: json['appointmentId'] ?? 0,
      patientId: json['patientId'] ?? 0,
      description: json['description'] ?? '',
      cost: json['cost'] != null ? double.parse(json['cost'].toString()) : 0.0,
      date:
          json['date'] != null ? DateTime.parse(json['date']) : DateTime.now(),
    );
  }
}
