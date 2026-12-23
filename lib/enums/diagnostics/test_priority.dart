/// Mirrors the server's TestPriority.
enum TestPriority {
  routine('ROUTINE'),
  urgent('URGENT');

  const TestPriority(this.wire);
  final String wire;

  static TestPriority fromWire(String value) => values.firstWhere((v) => v.wire == value);
}
