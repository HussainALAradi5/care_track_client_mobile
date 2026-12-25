import '../../l10n/texts.dart';

/// Asking for another time for a visit, for the patient and for the staff who decide. Times come isolated already.
class MoveTexts {
  const MoveTexts._();

  static String get move => texts.moveMove;
  static String get title => texts.moveTitle;
  static String get subtitle => texts.moveSubtitle;
  static String get now => texts.moveNow;
  static String get newTime => texts.moveNewTime;
  static String get chooseTime => texts.moveChooseTime;
  static String stays(String time) => texts.moveStays(time);
  static String get send => texts.moveSend;
  static String get sent => texts.moveSent;
  static String get notMovable => texts.moveNotMovable;
  static String get notMovableHint => texts.moveNotMovableHint;
  static String get keep => texts.moveKeep;
  static String asked(String time) => texts.moveAsked(time);
  static String get withdraw => texts.moveWithdraw;
  static String get withdrawTitle => texts.moveWithdrawTitle;
  static String get withdrawBody => texts.moveWithdrawBody;
  static String get cancelBody => texts.moveCancelBody;
  static String movedTo(String time) => texts.moveMovedTo(time);
  static String from(String time) => texts.moveFrom(time);
  static String get confirmTitle => texts.moveConfirmTitle;
  static String confirmBody(String time) => texts.moveConfirmBody(time);
  static String get confirmed => texts.moveConfirmed;
  static String get rejectBody => texts.moveRejectBody;
}
