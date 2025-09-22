import 'package:medcare_noobiezz/services/queue_service.dart';

Data? findDataByPatientId(int patientId, Map<String, List<Data>> q) {
  for (var dataList in q.values) {
    try {
      return dataList.firstWhere((data) => data.patientId == patientId);
    } catch (e) {
      continue;
    }
  }
  return null;
}
