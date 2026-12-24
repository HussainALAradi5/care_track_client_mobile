/// Mirrors the server's MedicineControl: how strictly a medicine is controlled.
enum MedicineControl {
  notChecked('NOT_CHECKED'),
  ordinary('ORDINARY'),

  /// On the health authority's list: a month at a time, with a signed paper and ID cards.
  semiControlled('SEMI_CONTROLLED'),

  /// Narcotic or psychotropic: never prescribed here.
  controlled('CONTROLLED');

  const MedicineControl(this.wire);
  final String wire;

  static MedicineControl fromWire(String value) => values.firstWhere((c) => c.wire == value);
}
