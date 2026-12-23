/// Mirrors the server's TestKind.
enum TestKind {
  laboratory('LABORATORY'),
  imaging('IMAGING');

  const TestKind(this.wire);
  final String wire;

  static TestKind fromWire(String value) => values.firstWhere((v) => v.wire == value);
}
