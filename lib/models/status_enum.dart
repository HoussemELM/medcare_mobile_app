enum Status {
  upcoming("Upcoming"),
  completed("Completed"),
  inreview("Inreview"),
  cancelled("Canceled");

  final String c;
  const Status(this.c);
  String get value {
    return c;
  }
}
