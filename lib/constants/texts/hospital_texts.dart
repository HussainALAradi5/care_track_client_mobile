import '../../utilities/text/isolate.dart';
import '../../l10n/texts.dart';

/// Text of the hospital search screens.
class HospitalTexts {
  const HospitalTexts._();

  static String get nearTitle => texts.hospitalNearTitle;
  static String get nearSubtitle => texts.hospitalNearSubtitle;
  static String get filterLabel => texts.hospitalFilterLabel;
  static String get all => texts.hospitalAll;
  static String closesAt(String time) => texts.hospitalClosesAt(isolate(time));
  static String opensAt(String when) => texts.hospitalOpensAt(isolate(when));
  static String get today => texts.hospitalToday;
  static String get emptyTitle => texts.hospitalEmptyTitle;
  static String get emptyHint => texts.hospitalEmptyHint;
  static String get findTitle => texts.hospitalFindTitle;
  static String get findSubtitle => texts.hospitalFindSubtitle;
  static String get country => texts.hospitalCountry;
  static String get anyCountry => texts.hospitalAnyCountry;
  static String get city => texts.hospitalCity;
  static String get anyCity => texts.hospitalAnyCity;
  static String get typeLabel => texts.hospitalTypeLabel;
  static String get publicAndPrivate => texts.hospitalPublicAndPrivate;
  static String get findEmpty => texts.hospitalFindEmpty;
  static String get findEmptyHint => texts.hospitalFindEmptyHint;
  static String get signInToBook => texts.hospitalSignInToBook;
}
