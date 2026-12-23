/// Mirrors the server's ClinicalSessionStatus.
enum ClinicalSessionStatus {
  absent('ABSENT'),
  inProgress('IN_PROGRESS'),
  completed('COMPLETED');

  const ClinicalSessionStatus(this.wire);
  final String wire;

  static ClinicalSessionStatus fromWire(String value) => values.firstWhere((v) => v.wire == value);
}
