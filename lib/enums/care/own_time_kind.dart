/// Mirrors the server's OwnTimeKind.
enum OwnTimeKind {
  visit('VISIT'),
  request('REQUEST');

  const OwnTimeKind(this.wire);
  final String wire;

  static OwnTimeKind fromWire(String value) => values.firstWhere((kind) => kind.wire == value);
}
