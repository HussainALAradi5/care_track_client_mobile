import '../../utilities/text/isolate.dart';
import '../../l10n/texts.dart';

/// Text about a child and their guardians on the screens of staff who care for them.
class GuardianTexts {
  const GuardianTexts._();

  static String child(String age) => texts.guardianChild(isolate(age));
  static String get contacts => texts.guardianContacts;
  static String get noGuardians => texts.guardianNoGuardians;
  static String get nextOfKin => texts.guardianNextOfKin;
  static String get noNextOfKin => texts.guardianNoNextOfKin;
  static String get noPhone => texts.guardianNoPhone;
  static String get hide => texts.guardianHide;
  static String get hideTitle => texts.guardianHideTitle;
  static String get hideMessage => texts.guardianHideMessage;
  static String get hideReason => texts.guardianHideReason;
  static String hidden(String reason) => texts.guardianHidden(isolate(reason));
  static String get hiddenDone => texts.guardianHiddenDone;
  static String get show => texts.guardianShow;
  static String get showTitle => texts.guardianShowTitle;
  static String get showMessage => texts.guardianShowMessage;
  static String get shown => texts.guardianShown;
  static String get websiteOnly => texts.guardianWebsiteOnly;
}
