import '../../utilities/text/isolate.dart';
import '../../l10n/texts.dart';
import '../../enums/privacy/privacy_request_kind.dart';

/// Text of the My data screen and the privacy notice.
class PrivacyTexts {
  const PrivacyTexts._();

  static String get title => texts.privacyTitle;
  static String titleOf(String name) => texts.privacyTitleOf(isolate(name));
  static String get profileTitle => texts.privacyProfileTitle;
  static String get profileBody => texts.privacyProfileBody;

  static String get noticeTitle => texts.privacyNoticeTitle;
  static String get answersFor => texts.privacyAnswersFor;
  static String get read => texts.privacyRead;
  static String get english => texts.privacyEnglish;
  static const arabic = 'العربية';

  static String get copyTitle => texts.privacyCopyTitle;
  static String get copyBody => texts.privacyCopyBody;
  static String get notPatient => texts.privacyNotPatient;
  static String get save => texts.privacySave;
  static String get saved => texts.privacySaved;
  static String get otherAccount => texts.privacyOtherAccount;

  static String get askTitle => texts.privacyAskTitle;
  static String get organization => texts.privacyOrganization;
  static String get kind => texts.privacyKind;
  static String get details => texts.privacyDetails;
  static String get detailsHint => texts.privacyDetailsHint;
  static String get stopUseHint => texts.privacyStopUseHint;
  static String get send => texts.privacySend;
  static String get sent => texts.privacySent;

  static String get mineTitle => texts.privacyMineTitle;
  static String get empty => texts.privacyEmpty;
  static String get emptyHint => texts.privacyEmptyHint;
  static String asked(String organization, String when) => texts.privacyAsked(isolate(organization), isolate(when));
  static String due(String when) => texts.privacyDue(isolate(when));
  static String answeredBy(String name) => texts.privacyAnsweredBy(isolate(name));
  static String get complain => texts.privacyComplain;
  static String get withdraw => texts.privacyWithdraw;
  static String get withdrawTitle => texts.privacyWithdrawTitle;
  static String get withdrawBody => texts.privacyWithdrawBody;
  static String get withdrawn => texts.privacyWithdrawn;

  static String get answerOnWebsite => texts.privacyAnswerOnWebsite;

  static Map<PrivacyRequestKind, String> get kinds => {
    PrivacyRequestKind.correction: texts.privacyKindsCorrection,
    PrivacyRequestKind.stopUse: texts.privacyKindsStopUse,
    PrivacyRequestKind.problem: texts.privacyKindsProblem,
  };
}
