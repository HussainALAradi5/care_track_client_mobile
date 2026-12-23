/// A file the person chose from the device; [bytes] is set when the platform gives no path.
class PickedAttachment {
  const PickedAttachment({required this.name, this.path, this.bytes, this._size});

  final String name;
  final String? path;
  final List<int>? bytes;
  final int? _size;

  /// In bytes; null when the device does not say.
  int? get size => _size ?? bytes?.length;
}
