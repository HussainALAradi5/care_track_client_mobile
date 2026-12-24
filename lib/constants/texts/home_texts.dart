import '../../utilities/text/isolate.dart';
import '../../l10n/texts.dart';

class HomeTexts {
  const HomeTexts._();

  static String greeting(String name) => name.isEmpty ? texts.homeGreeting : texts.homeGreeting2(isolate(name));
  static String get subtitle => texts.homeSubtitle;
  static String get openRequests => texts.homeOpenRequests;
  static String get upcoming => texts.homeUpcoming;
  static String get completed => texts.homeCompleted;
  static String get nextVisit => texts.homeNextVisit;
  static String get noNextVisit => texts.homeNoNextVisit;
  static String get noNextVisitHint => texts.homeNoNextVisitHint;
  static String get journey => texts.homeJourney;
}
