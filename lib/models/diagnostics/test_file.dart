import '../../enums/files/media_status.dart';

/// Server TestFileDto: a picture or PDF of one result version.
class TestFile {
  const TestFile({required this.id, required this.contentType, required this.sizeBytes, required this.status});

  final String id;
  final String contentType;
  final int sizeBytes;
  final MediaStatus status;

  factory TestFile.fromJson(Map<String, dynamic> json) => TestFile(
    id: json['id'] as String,
    contentType: json['contentType'] as String,
    sizeBytes: (json['sizeBytes'] as num).toInt(),
    status: MediaStatus.fromWire(json['status'] as String),
  );
}
