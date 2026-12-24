/// Server PrivacyRequestOutcome: how a request was answered.
enum PrivacyRequestOutcome {
  done('DONE'),
  partly('PARTLY'),
  refused('REFUSED');

  const PrivacyRequestOutcome(this.wire);
  final String wire;

  static PrivacyRequestOutcome fromWire(String value) => values.firstWhere((o) => o.wire == value);
}
