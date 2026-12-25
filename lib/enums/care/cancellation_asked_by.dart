/// Who wanted a visit cancelled that staff cancelled. Mirrors the server's CancellationAskedBy.
enum CancellationAskedBy {
  patient('PATIENT'),
  hospital('HOSPITAL');

  const CancellationAskedBy(this.wire);
  final String wire;

  static CancellationAskedBy? fromWire(String? value) => values.where((asker) => asker.wire == value).firstOrNull;
}
