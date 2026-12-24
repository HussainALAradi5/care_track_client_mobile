/// Mirrors the server's LicenceState: how a professional licence stands today.
enum LicenceState {
  missing('MISSING'),
  valid('VALID'),
  expiresSoon('EXPIRES_SOON'),
  expired('EXPIRED');

  const LicenceState(this.wire);
  final String wire;

  static LicenceState fromWire(String value) => values.firstWhere((s) => s.wire == value);
}
