import '../../l10n/texts.dart';
import '../../utilities/text/isolate.dart';

/// Text of the person's own names, their ID card, and the code a hospital printed.
class IdentityTexts {
  const IdentityTexts._();

  static String get firstName => texts.identityFirstName;
  static String get middleName => texts.identityMiddleName;
  static String get familyName => texts.identityFamilyName;
  static String get nameHint => texts.identityNameHint;
  static String get askQuestion => texts.identityAskQuestion;
  static String get askHint => texts.identityAskHint;
  static String get haveCode => texts.identityHaveCode;
  static String get noCode => texts.identityNoCode;
  static String get code => texts.identityCode;
  static String get codeHint => texts.identityCodeHint;
  static String get birthDate => texts.identityBirthDate;
  static String get open => texts.identityOpen;
  static String get opened => texts.identityOpened;
  static String get wantsBoth => texts.identityWantsBoth;
  static String get nameTitle => texts.identityNameTitle;
  static String get nameSave => texts.identityNameSave;
  static String get nameSaved => texts.identityNameSaved;
  static String get nameLocked => texts.identityNameLocked;
  static String get bringCard => texts.identityBringCard;
  static String get cardChecked => texts.identityCardChecked;
  static String cprEnd(String digits) => texts.identityCprEnd(isolate(digits));
}
