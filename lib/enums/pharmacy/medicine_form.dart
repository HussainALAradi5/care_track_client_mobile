/// Mirrors the server's MedicineForm: what a medicine is made as.
enum MedicineForm {
  tablet('TABLET'),
  capsule('CAPSULE'),
  liquid('LIQUID'),
  injection('INJECTION'),
  cream('CREAM'),
  inhaler('INHALER'),
  patch('PATCH'),
  other('OTHER');

  const MedicineForm(this.wire);
  final String wire;

  static MedicineForm fromWire(String value) => values.firstWhere((f) => f.wire == value);
}
