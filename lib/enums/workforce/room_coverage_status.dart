/// Mirrors the server's RoomCoverageStatus.
enum RoomCoverageStatus {
  planned('PLANNED'),
  checkedIn('CHECKED_IN'),
  checkedOut('CHECKED_OUT');

  const RoomCoverageStatus(this.wire);
  final String wire;

  static RoomCoverageStatus fromWire(String value) => values.firstWhere((v) => v.wire == value);
}
