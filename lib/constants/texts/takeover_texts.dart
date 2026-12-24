import '../../utilities/text/isolate.dart';
import '../../l10n/texts.dart';

/// Text of asking a colleague to take over an open visit.
class TakeoverTexts {
  const TakeoverTexts._();

  static String askedTitle(String name) => texts.takeoverAskedTitle(isolate(name));
  static String get askedHint => texts.takeoverAskedHint;
  static String get accept => texts.takeoverAccept;
  static String get decline => texts.takeoverDecline;
  static String get accepted => texts.takeoverAccepted;
  static String get declined => texts.takeoverDeclined;

  static String waitingTitle(String name) => texts.takeoverWaitingTitle(isolate(name));
  static String get waitingHint => texts.takeoverWaitingHint;
  static String get withdraw => texts.takeoverWithdraw;
  static String get withdrawn => texts.takeoverWithdrawn;

  static String get inRoom => texts.takeoverInRoom;
  static String get free => texts.takeoverFree;
  static String get ask => texts.takeoverAsk;
  static String asked(String name) => texts.takeoverAsked(isolate(name));
}
