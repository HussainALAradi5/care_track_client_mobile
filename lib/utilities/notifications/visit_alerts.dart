import '../../constants/texts/reminder_texts.dart';
import '../../models/care/coming_reminder.dart';
import '../../models/notifications/phone_alert.dart';
import '../../models/notifications/visit_alert_target.dart';
import '../time/dates.dart';

/// What the phone shows for a coming reminder of [personId], in the language of now.
PhoneAlert visitAlert(ComingReminder reminder, String personId) {
  final isOtherClock = reminder.startsAt.toLocal().timeZoneOffset.inMinutes != reminder.utcOffsetMinutes;
  final clock = timeOfDayLabel(onClock(reminder.startsAt, reminder.utcOffsetMinutes));
  final time = isOtherClock ? ReminderTexts.hospitalTime(clock) : clock;
  return PhoneAlert(
    id: _alertId(reminder),
    title: ReminderTexts.alertTitle,
    body: ReminderTexts.body(
      time: time,
      isDayBefore: reminder.isDayBefore,
      isForChild: reminder.aboutPatientId != null,
    ),
    showAt: reminder.remindAt,
    isQuiet: reminder.isQuiet,
    payload: VisitAlertTarget(
      personId: personId,
      hospitalId: reminder.hospitalId,
      childId: reminder.aboutPatientId,
    ).toPayload(),
  );
}

/// The same for the same reminder every time, and small enough for the phone's 32 bits.
int _alertId(ComingReminder reminder) =>
    int.parse(reminder.appointmentId.replaceAll('-', '').substring(0, 7), radix: 16) * 2 +
    (reminder.isDayBefore ? 1 : 0);
