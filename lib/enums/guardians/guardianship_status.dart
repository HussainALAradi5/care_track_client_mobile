/// Server GuardianshipStatus: where a request to look after a child stands.
enum GuardianshipStatus {
  waiting('WAITING'),
  confirmed('CONFIRMED'),
  refused('REFUSED'),
  ended('ENDED');

  const GuardianshipStatus(this.wire);
  final String wire;

  static GuardianshipStatus fromWire(String value) => values.firstWhere((s) => s.wire == value);
}
