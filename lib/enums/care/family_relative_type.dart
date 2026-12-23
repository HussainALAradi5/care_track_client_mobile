/// Mirrors the server's FamilyRelativeType.
enum FamilyRelativeType {
  parent('PARENT'),
  sibling('SIBLING'),
  child('CHILD'),
  grandparent('GRANDPARENT'),
  other('OTHER');

  const FamilyRelativeType(this.wire);
  final String wire;

  static FamilyRelativeType fromWire(String value) => values.firstWhere((v) => v.wire == value);
}
