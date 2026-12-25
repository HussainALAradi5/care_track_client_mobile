import '../../constants/scheduling.dart';
import '../../models/care/booking_day.dart';
import '../../models/care/booking_options.dart';
import '../../models/care/time_slot.dart';
import 'dates.dart';

/// The consultation times that begin on one day of the hospital's calendar and fit inside its opening times, every
/// slot step from each opening. A hospital that never closes offers the usual hours of the day. Past starts are
/// flagged so the picker shows but disables them. The server checks the hours again, and staff the doctor's shift.
List<TimeSlot> daySlots(BookingOptions options, BookingDay day, int durationMinutes, DateTime now) {
  final midnight = DateTime.parse('${day.date}T00:00:00Z').subtract(Duration(minutes: day.utcOffsetMinutes));
  final nextDay = midnight.add(const Duration(days: 1));
  final allDay = options.is24Hours;
  final first = allDay ? midnight.add(const Duration(hours: Scheduling.dayStartHour)) : midnight;
  // A visit may run past midnight when the hospital is open then; it only has to begin on this day.
  final last = allDay ? midnight.add(const Duration(hours: Scheduling.dayEndHour)) : null;
  final length = Duration(minutes: durationMinutes);
  final slots = <TimeSlot>[];
  for (final open in options.openTimes) {
    if (!open.endsAt.isAfter(first) || !open.startsAt.isBefore(nextDay)) continue;
    final end = last != null && last.isBefore(open.endsAt) ? last : open.endsAt;
    for (
      var start = open.startsAt.isBefore(first) ? first : open.startsAt;
      start.isBefore(nextDay) && !start.add(length).isAfter(end);
      start = start.add(const Duration(minutes: Scheduling.slotStepMinutes))
    ) {
      slots.add(
        TimeSlot(
          startsAt: start,
          endsAt: start.add(length),
          clock: onClock(start, day.utcOffsetMinutes),
          past: !start.isAfter(now),
        ),
      );
    }
  }
  return slots;
}
