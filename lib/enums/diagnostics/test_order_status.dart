/// Mirrors the server's TestOrderStatus.
enum TestOrderStatus {
  ordered('ORDERED'),
  started('STARTED'),
  resulted('RESULTED'),
  stopped('STOPPED'),
  cancelled('CANCELLED');

  const TestOrderStatus(this.wire);
  final String wire;

  static TestOrderStatus fromWire(String value) => values.firstWhere((v) => v.wire == value);
}
