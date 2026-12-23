/// Mirrors the server's AllergyState. [notAsked] never counts as safe.
enum AllergyState {
  notAsked('NOT_ASKED'),
  noneKnown('NONE_KNOWN'),
  recorded('RECORDED');

  const AllergyState(this.wire);
  final String wire;

  static AllergyState fromWire(String value) => values.firstWhere((v) => v.wire == value);
}
