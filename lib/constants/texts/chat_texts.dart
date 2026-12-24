import '../../utilities/text/isolate.dart';
import '../../l10n/texts.dart';
import '../../enums/chat/conversation_kind.dart';

/// Text of the chat screens.
class ChatTexts {
  const ChatTexts._();

  static String get title => texts.chatTitle;
  static String get empty => texts.chatEmpty;
  static String get emptyHint => texts.chatEmptyHint;
  static String get newConversation => texts.chatNewConversation;
  static String get chooseHospital => texts.chatChooseHospital;
  static String get searchPeople => texts.chatSearchPeople;
  static String about(String name, String child) => texts.chatAbout(isolate(name), isolate(child));
  static String guardianOf(String child) => texts.chatGuardianOf(isolate(child));
  static String get patientSupport => texts.chatPatientSupport;
  static String get noContacts => texts.chatNoContacts;
  static String get typing => texts.chatTyping;
  static String get attach => texts.chatAttach;
  static String get checkingFile => texts.chatCheckingFile;
  static String get uploadFailed => texts.chatUploadFailed;
  static String get removeUpload => texts.chatRemoveUpload;
  static String get edit => texts.chatEdit;
  static String get delete => texts.chatDelete;
  static String get historyTitle => texts.chatHistoryTitle;
  static String get mute => texts.chatMute;
  static String get unmute => texts.chatUnmute;
  static String get hide => texts.chatHide;
  static const badgeFontSize = 11.0;
  static String get noRecipients => texts.chatNoRecipients;
  static String get duplicateKey => texts.chatDuplicateKey;
  static String get notAtHospital => texts.chatNotAtHospital;
  static String waiting(int seconds) => texts.chatSeconds(seconds);
  static Map<ConversationKind, String> get kinds => {
    ConversationKind.staff: texts.chatKindsStaff,
    ConversationKind.patientCare: texts.chatKindsPatientCare,
    ConversationKind.patientSupport: texts.chatKindsPatientSupport,
  };
  static Map<String, String> get errors => {
    'CHAT_NO_ACTIVE_RECIPIENT': noRecipients,
    'CHAT_IDEMPOTENCY_CONFLICT': duplicateKey,
    'CHAT_NOT_AT_HOSPITAL': notAtHospital,
  };
  static String get open => texts.chatOpen;
  static String get composerHint => texts.chatComposerHint;
  static String get send => texts.chatSend;
  static String get reply => texts.chatReply;
  static String get replyingTo => texts.chatReplyingTo;
  static String get cancel => texts.chatCancel;
  static String get sending => texts.chatSending;
  static String get notSent => texts.chatNotSent;
  static String get retry => texts.chatRetry;
  static String get deleted => texts.chatDeleted;
  static String get edited => texts.chatEdited;
  static String get attachments => texts.chatAttachments;
  static String get loadOlder => texts.chatLoadOlder;
  static String get loadFailed => texts.chatLoadFailed;
  static String get delivered => texts.chatDelivered;
  static String get read => texts.chatRead;
  static String get sent => texts.chatSent;
  static const maxBadge = 99;
}
