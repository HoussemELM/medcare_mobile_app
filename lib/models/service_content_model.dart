class ServiceContentModel {
  String name, description, serviceType;
  int price;
  ServiceContentModel(
      {required this.name,
      required this.description,
      required this.serviceType,
      required this.price});
  factory ServiceContentModel.fromJson(Map<String, dynamic> jsonData) {
    return ServiceContentModel(
        name: jsonData["name"],
        description: jsonData["description"],
        serviceType: jsonData['serviceType'],
        price: jsonData["price"]);
  }
}
