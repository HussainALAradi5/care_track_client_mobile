/// Server ChargeableType: what a charge is for.
enum ChargeableType {
  consultation('CONSULTATION'),
  medicine('MEDICINE');

  const ChargeableType(this.wire);
  final String wire;

  static ChargeableType fromWire(String value) => values.firstWhere((t) => t.wire == value);
}
