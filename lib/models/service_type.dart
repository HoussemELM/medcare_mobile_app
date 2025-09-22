enum ServiceType {
  consultation("Consultation"),
  radio("Radio"),
  test("Test"),
  operation("Operation");

  final String c;
  const ServiceType(this.c);
  String get value {
    return c;
  }
}
