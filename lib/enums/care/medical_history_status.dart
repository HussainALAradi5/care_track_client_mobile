/// Mirrors the server's MedicalHistoryStatus.
enum MedicalHistoryStatus {
  active('ACTIVE'),
  resolved('RESOLVED'),
  unknown('UNKNOWN');

  const MedicalHistoryStatus(this.wire);
  final String wire;

  static MedicalHistoryStatus fromWire(String value) => values.firstWhere((v) => v.wire == value);
}
