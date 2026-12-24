/// Server PrivacyRequestKind: what a person asks about their own data.
enum PrivacyRequestKind {
  correction('CORRECTION'),
  stopUse('STOP_USE'),
  problem('PROBLEM');

  const PrivacyRequestKind(this.wire);
  final String wire;

  static PrivacyRequestKind fromWire(String value) => values.firstWhere((k) => k.wire == value);
}
