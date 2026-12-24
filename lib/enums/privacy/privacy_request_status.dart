/// Server PrivacyRequestStatus.
enum PrivacyRequestStatus {
  waiting('WAITING'),
  answered('ANSWERED'),
  withdrawn('WITHDRAWN');

  const PrivacyRequestStatus(this.wire);
  final String wire;

  static PrivacyRequestStatus fromWire(String value) => values.firstWhere((s) => s.wire == value);
}
