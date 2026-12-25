import '../../l10n/texts.dart';

/// Text of visit reminders. What the phone shows can be read on a locked screen: no name, hospital or doctor.
class ReminderTexts {
  const ReminderTexts._();

  static String get channel => texts.reminderChannel;
  static String get quietChannel => texts.reminderQuietChannel;
  static String get alertTitle => texts.reminderAlertTitle;
  static String hospitalTime(String time) => texts.reminderHospitalTime(time);

  static String body({required String time, required bool isDayBefore, required bool isForChild}) =>
      switch ((isDayBefore, isForChild)) {
        (false, false) => texts.reminderTwoDays(time),
        (true, false) => texts.reminderTomorrow(time),
        (false, true) => texts.reminderChildTwoDays(time),
        (true, true) => texts.reminderChildTomorrow(time),
      };

  static String get offerTitle => texts.reminderOfferTitle;
  static String get offerMessage => texts.reminderOfferMessage;
  static String get offerAccept => texts.reminderOfferAccept;
  static String get offerDecline => texts.reminderOfferDecline;
  static String get statusOn => texts.reminderStatusOn;
  static String get statusOff => texts.reminderStatusOff;
  static String get turnOn => texts.reminderTurnOn;
}
