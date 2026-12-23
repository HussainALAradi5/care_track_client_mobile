import '../../enums/files/media_status.dart';

/// Server ChatAttachmentDto: status QUARANTINED means it cannot be downloaded yet.
class ChatAttachment {
  const ChatAttachment({
    required this.assetId,
    required this.contentType,
    required this.sizeBytes,
    required this.status,
  });

  final String assetId;
  final String contentType;
  final int sizeBytes;
  final MediaStatus status;

  factory ChatAttachment.fromJson(Map<String, dynamic> json) => ChatAttachment(
    assetId: json['assetId'] as String,
    contentType: json['contentType'] as String,
    sizeBytes: (json['sizeBytes'] as num).toInt(),
    status: MediaStatus.fromWire(json['status'] as String),
  );
}
