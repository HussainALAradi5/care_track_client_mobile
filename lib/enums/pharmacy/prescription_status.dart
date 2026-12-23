/// Mirrors the server's PrescriptionStatus.
enum PrescriptionStatus {
  issued('ISSUED'),
  partiallyCollected('PARTIALLY_COLLECTED'),
  collected('COLLECTED'),
  cancelled('CANCELLED');

  const PrescriptionStatus(this.wire);
  final String wire;

  static PrescriptionStatus fromWire(String value) => values.firstWhere((s) => s.wire == value);
}
