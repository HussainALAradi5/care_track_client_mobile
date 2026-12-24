import '../../utilities/text/isolate.dart';
import '../../l10n/texts.dart';

/// Text of the shifts screen.
class ShiftTexts {
  const ShiftTexts._();

  static String get title => texts.shiftTitle;
  static String get subtitle => texts.shiftSubtitle;
  static String get addTitle => texts.shiftAddTitle;
  static String get clinician => texts.shiftClinician;
  static String get date => texts.shiftDate;
  static String get start => texts.shiftStart;
  static String get length => texts.shiftLength;
  static String hours(int hours) => texts.shiftHours(hours);
  static String get add => texts.shiftAdd;
  static String get added => texts.shiftAdded;
  static String get noClinicians => texts.shiftNoClinicians;
  static String get everyone => texts.shiftEveryone;
  static String get empty => texts.shiftEmpty;
  static String get emptyHint => texts.shiftEmptyHint;
  static String get onShift => texts.shiftOnShift;
  static String get shiftEnded => texts.shiftShiftEnded;
  static String startsIn(String label) => texts.shiftStartsIn(isolate(label));
  static String get remove => texts.shiftRemove;
  static String get removeTitle => texts.shiftRemoveTitle;
  static String get removeBody => texts.shiftRemoveBody;
  static String get removed => texts.shiftRemoved;
  static String get inPast => texts.shiftInPast;
  static String get pickClinician => texts.shiftPickClinician;
  static String get preview => texts.shiftPreview;
}
