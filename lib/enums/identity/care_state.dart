/// Whether somebody can use the app for their own care (server CareState).
enum CareState {
  ready('READY'),
  birthDateMissing('BIRTH_DATE_MISSING'),
  underAge('UNDER_AGE');

  const CareState(this.wire);
  final String wire;

  /// The server refuses the patient routes anyway, so an answer without a state changes nothing.
  static CareState fromWire(String? value) => values.firstWhere((s) => s.wire == value, orElse: () => ready);
}
