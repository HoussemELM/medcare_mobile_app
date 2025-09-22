class Data {
  final int number;
  final int patientId;
  final String serviceType;

  Data(this.number, this.patientId, this.serviceType);

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(json['number'], json['patientId'], json["serviceType"]);
  }
}
