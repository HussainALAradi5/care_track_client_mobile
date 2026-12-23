import '../../enums/files/media_status.dart';

/// A file on the server, wherever it belongs: [path] is the route that gives its bytes to this reader.
class StoredFile {
  const StoredFile({required this.path, required this.name, required this.contentType, required this.status});

  final String path;

  /// The file name it is saved under.
  final String name;
  final String contentType;
  final MediaStatus status;

  bool get isOpen => status == MediaStatus.available;
  bool get isOpenPicture => isOpen && contentType.startsWith('image/');
}
