/// Mirrors the server's ValueComparison.
enum ValueComparison {
  below('BELOW'),
  inside('INSIDE'),
  above('ABOVE'),
  notCompared('NOT_COMPARED');

  const ValueComparison(this.wire);
  final String wire;

  static ValueComparison fromWire(String value) => values.firstWhere((v) => v.wire == value);
}
