import '../../enums/chat/conversation_kind.dart';

/// Server ChatContactDto: someone the caller may start a conversation with.
class ChatContact {
  const ChatContact({required this.userId, required this.name, required this.kind, this.patientId, this.patientName});

  final String userId;
  final String name;
  final ConversationKind kind;

  /// The child, when this contact is a guardian.
  final String? patientId;
  final String? patientName;

  factory ChatContact.fromJson(Map<String, dynamic> json) => ChatContact(
    userId: json['userId'] as String,
    name: json['name'] as String,
    kind: ConversationKind.fromWire(json['kind'] as String),
    patientId: json['patientId'] as String?,
    patientName: json['patientName'] as String?,
  );
}
