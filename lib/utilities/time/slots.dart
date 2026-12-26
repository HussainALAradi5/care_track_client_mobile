import '../../constants/scheduling.dart';
import '../../enums/care/own_time_kind.dart';
import '../../enums/care/slot_state.dart';
import '../../models/care/booking_day.dart';
import '../../models/care/free_times.dart';
import '../../models/care/open_time.dart';
import '../../models/care/time_slot.dart';
import 'dates.dart';

DateTime _midnightOf(BookingDay day) =>
    DateTime.parse('${day.date}T00:00:00Z').subtract(Duration(minutes: day.utcOffsetMinutes));

SlotState _stateOfOwn(OwnTimeKind kind) => switch (kind) {
  OwnTimeKind.visit => SlotState.myVisit,
  OwnTimeKind.request => SlotState.myRequest,
};

bool _covers(List<OpenTime> times, DateTime from, DateTime to) =>
    times.any((time) => !time.startsAt.isAfter(from) && !time.endsAt.isBefore(to));

/// The start times still to come on one day of the hospital's calendar, every slot step from each opening, and whether
/// each can be booked. A hospital that never closes lists the usual hours of the day, and outside them only what is
/// free or the patient's own. The visit being moved is where [currentStart] says. The server checks everything again.
List<TimeSlot> daySlots(FreeTimes times, BookingDay day, int durationMinutes, DateTime now, {DateTime? currentStart}) {
  final midnight = _midnightOf(day);
  final nextDay = midnight.add(const Duration(days: 1));
  final length = Duration(minutes: durationMinutes);

  SlotState stateOf(DateTime from) {
    if (currentStart != null && from.isAtSameMomentAs(currentStart)) return SlotState.current;
    for (final own in times.own) {
      if (!own.startsAt.isAfter(from) && own.endsAt.isAfter(from)) return _stateOfOwn(own.kind);
    }
    return _covers(times.free, from, from.add(length)) ? SlotState.free : SlotState.unavailable;
  }

  bool isUnusual(TimeSlot slot) =>
      times.options.is24Hours &&
      slot.state == SlotState.unavailable &&
      (slot.clock.hour < Scheduling.dayStartHour || slot.clock.hour >= Scheduling.dayEndHour);

  final slots = <TimeSlot>[];
  for (final open in times.options.openTimes) {
    // A visit may run past midnight when the hospital is open then; it only has to begin on this day.
    for (
      var start = open.startsAt.isBefore(midnight) ? midnight : open.startsAt;
      start.isBefore(nextDay) && !start.add(length).isAfter(open.endsAt);
      start = start.add(const Duration(minutes: Scheduling.slotStepMinutes))
    ) {
      if (!start.isAfter(now)) continue;
      final slot = TimeSlot(
        startsAt: start,
        endsAt: start.add(length),
        clock: onClock(start, day.utcOffsetMinutes),
        state: stateOf(start),
      );
      if (!isUnusual(slot)) slots.add(slot);
    }
  }
  return slots;
}

/// The patient's own visits and waiting requests that begin on this day and aren't over, with their real length.
List<TimeSlot> ownSlots(FreeTimes times, BookingDay day, DateTime now) {
  final midnight = _midnightOf(day);
  final nextDay = midnight.add(const Duration(days: 1));
  return [
    for (final own in times.own)
      if (!own.startsAt.isBefore(midnight) && own.startsAt.isBefore(nextDay) && own.endsAt.isAfter(now))
        TimeSlot(
          startsAt: own.startsAt,
          endsAt: own.endsAt,
          clock: onClock(own.startsAt, day.utcOffsetMinutes),
          state: _stateOfOwn(own.kind),
        ),
  ];
}
