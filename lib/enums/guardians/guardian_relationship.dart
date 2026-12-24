/// Server GuardianRelationship: what the person is to the child.
enum GuardianRelationship {
  father('FATHER'),
  mother('MOTHER'),
  legalGuardian('LEGAL_GUARDIAN');

  const GuardianRelationship(this.wire);
  final String wire;

  static GuardianRelationship fromWire(String value) => values.firstWhere((r) => r.wire == value);
}
