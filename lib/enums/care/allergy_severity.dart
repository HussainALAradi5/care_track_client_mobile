/// Mirrors the server's AllergySeverity.
enum AllergySeverity {
  mild('MILD'),
  moderate('MODERATE'),
  severe('SEVERE'),
  unknown('UNKNOWN');

  const AllergySeverity(this.wire);
  final String wire;

  static AllergySeverity fromWire(String value) => values.firstWhere((v) => v.wire == value);
}
