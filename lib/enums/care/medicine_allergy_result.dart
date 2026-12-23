/// Mirrors the server's MedicineAllergyResult. [notChecked] means the medicine has no ingredients yet, or nobody asked
/// the patient.
enum MedicineAllergyResult {
  match('MATCH'),
  related('RELATED'),
  notChecked('NOT_CHECKED'),
  noMatch('NO_MATCH');

  const MedicineAllergyResult(this.wire);
  final String wire;

  static MedicineAllergyResult fromWire(String value) => values.firstWhere((v) => v.wire == value);
}
