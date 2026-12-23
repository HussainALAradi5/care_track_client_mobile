/// Mirrors the server's AllergyKind. A written name can't be compared with medicines.
enum AllergyKind {
  ingredient('INGREDIENT'),
  group('GROUP'),
  written('WRITTEN');

  const AllergyKind(this.wire);
  final String wire;

  static AllergyKind fromWire(String value) => values.firstWhere((v) => v.wire == value);
}
