/// The server's limits on a prescription.
class PrescriptionRules {
  const PrescriptionRules._();

  static const maxMedicines = 20;
  static const doseMax = 120;
  static const routeMax = 100;
  static const frequencyMax = 120;
  static const maxDays = 365;
  static const cancelReasonMax = 500;
}
