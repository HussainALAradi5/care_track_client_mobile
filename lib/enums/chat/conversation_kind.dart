import '../../constants/texts/chat_texts.dart';

/// Server ConversationKind: what a conversation is for.
enum ConversationKind {
  staff('STAFF'),
  patientCare('PATIENT_CARE'),
  patientSupport('PATIENT_SUPPORT');

  const ConversationKind(this.wire);
  final String wire;

  String get label => ChatTexts.kinds[this]!;

  static ConversationKind fromWire(String value) => values.firstWhere((kind) => kind.wire == value);
}
