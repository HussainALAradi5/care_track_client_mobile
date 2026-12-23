/// Mirrors the server's TestResultState.
enum TestResultState {
  none('NONE'),
  waitingForReview('WAITING_FOR_REVIEW'),
  correcting('CORRECTING'),
  reviewed('REVIEWED');

  const TestResultState(this.wire);
  final String wire;

  static TestResultState fromWire(String value) => values.firstWhere((v) => v.wire == value);
}
