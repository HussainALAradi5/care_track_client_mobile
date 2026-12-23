/// Where the file check stands. Only an available file can be opened.
enum MediaStatus {
  quarantined('QUARANTINED'),
  available('AVAILABLE'),
  rejected('REJECTED'),
  revoked('REVOKED');

  const MediaStatus(this.wire);
  final String wire;

  static MediaStatus fromWire(String value) => values.firstWhere((s) => s.wire == value);
}
