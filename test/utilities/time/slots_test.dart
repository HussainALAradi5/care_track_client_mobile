import 'package:care_track_client_mobile/enums/care/own_time_kind.dart';
import 'package:care_track_client_mobile/enums/care/slot_state.dart';
import 'package:care_track_client_mobile/models/care/booking_day.dart';
import 'package:care_track_client_mobile/models/care/booking_options.dart';
import 'package:care_track_client_mobile/models/care/free_times.dart';
import 'package:care_track_client_mobile/models/care/open_time.dart';
import 'package:care_track_client_mobile/models/care/own_time.dart';
import 'package:care_track_client_mobile/utilities/time/dates.dart';
import 'package:care_track_client_mobile/utilities/time/slots.dart';
import 'package:flutter_test/flutter_test.dart';

OpenTime span(String from, String to) => OpenTime(startsAt: DateTime.parse(from), endsAt: DateTime.parse(to));

OwnTime own(String from, String to, OwnTimeKind kind) =>
    OwnTime(startsAt: DateTime.parse(from), endsAt: DateTime.parse(to), kind: kind);

/// Without other [free] times the doctor is free whenever the hospital is open.
FreeTimes options(
  List<(String, String)> open, {
  bool is24Hours = false,
  List<OpenTime>? free,
  List<OwnTime> own = const [],
}) {
  final openTimes = [for (final (from, to) in open) span(from, to)];
  return FreeTimes(
    options: BookingOptions(
      price: 0,
      timeZone: 'Asia/Bahrain',
      is24Hours: is24Hours,
      days: const [],
      openTimes: openTimes,
    ),
    free: free ?? openTimes,
    own: own,
  );
}

List<String> labels(FreeTimes options, String day, int minutes, {int offset = 180}) => [
  for (final slot in daySlots(
    options,
    BookingDay(date: day, utcOffsetMinutes: offset),
    minutes,
    DateTime.utc(2026, 12),
  ))
    timeOfDayLabel(slot.clock),
];

void main() {
  test('keeps every visit inside the opening times, with the break left out', () {
    // 08:00-09:00 and 16:00-17:00 in Bahrain.
    final open = options([
      ('2026-12-16T05:00:00Z', '2026-12-16T06:00:00Z'),
      ('2026-12-16T13:00:00Z', '2026-12-16T14:00:00Z'),
    ]);
    expect(labels(open, '2026-12-16', 45), ['08:00', '08:15', '16:00', '16:15']);
    expect(labels(open, '2026-12-17', 45), isEmpty);
  });

  test('puts times after midnight on the day they begin', () {
    // 23:00 on the 16th until 01:00 on the 17th.
    final open = options([('2026-12-16T20:00:00Z', '2026-12-16T22:00:00Z')]);
    expect(labels(open, '2026-12-16', 30), ['23:00', '23:15', '23:30', '23:45']);
    expect(labels(open, '2026-12-17', 30), ['00:00', '00:15', '00:30']);
  });

  test('offers the usual hours at a hospital that never closes', () {
    final all = labels(
      options([('2026-12-15T21:00:00Z', '2026-12-29T21:00:00Z')], is24Hours: true, free: const []),
      '2026-12-16',
      30,
    );
    expect((all.first, all.last), ('08:00', '19:45'));
    final night = options(
      [('2026-12-15T21:00:00Z', '2026-12-29T21:00:00Z')],
      is24Hours: true,
      free: [span('2026-12-16T18:00:00Z', '2026-12-16T18:30:00Z')],
    );
    expect(labels(night, '2026-12-16', 30).sublist(47), ['19:45', '21:00']);
  });

  test("uses the hospital's clock, not the device's", () {
    final open = options([('2026-12-16T04:00:00Z', '2026-12-16T05:00:00Z')]);
    expect(labels(open, '2026-12-16', 60, offset: 240), ['08:00']);
    expect(labels(open, '2026-12-16', 60), ['07:00']);
  });

  test('leaves out starts that are not after now', () {
    final slots = daySlots(
      options([('2026-12-16T05:00:00Z', '2026-12-16T06:00:00Z')]),
      const BookingDay(date: '2026-12-16', utcOffsetMinutes: 180),
      15,
      DateTime.utc(2026, 12, 16, 5, 15),
    );
    expect(slots.map((s) => timeOfDayLabel(s.clock)), ['08:30', '08:45']);
  });

  test("says what is the patient's own, and nothing about the rest", () {
    // Open 08:00-10:00; the doctor is free 08:00-08:30 and 09:30-10:00.
    final times = options(
      [('2026-12-16T05:00:00Z', '2026-12-16T07:00:00Z')],
      free: [
        span('2026-12-16T05:00:00Z', '2026-12-16T05:30:00Z'),
        span('2026-12-16T06:30:00Z', '2026-12-16T07:00:00Z'),
      ],
      own: [
        own('2026-12-16T05:30:00Z', '2026-12-16T06:00:00Z', OwnTimeKind.visit),
        own('2026-12-16T06:00:00Z', '2026-12-16T06:15:00Z', OwnTimeKind.request),
      ],
    );
    const day = BookingDay(date: '2026-12-16', utcOffsetMinutes: 180);
    List<SlotState> states({DateTime? moved}) => [
      for (final slot in daySlots(times, day, 30, DateTime.utc(2026, 12), currentStart: moved)) slot.state,
    ];
    expect(states(), [
      SlotState.free,
      SlotState.unavailable,
      SlotState.myVisit,
      SlotState.myVisit,
      SlotState.myRequest,
      SlotState.unavailable,
      SlotState.free,
    ]);
    expect(states(moved: DateTime.utc(2026, 12, 16, 5)).first, SlotState.current);
    expect(ownSlots(times, day, DateTime.utc(2026, 12, 16, 6)).map((s) => timeOfDayLabel(s.clock)), ['09:00']);
  });

  test("a visit shows the hospital's time, and names the zone only when the device differs", () {
    final (from, to) = (DateTime.utc(2026, 12, 16, 21, 30), DateTime.utc(2026, 12, 16, 22));
    final here = from.toLocal().timeZoneOffset.inMinutes;
    expect(visitTime(from, to, utcOffsetMinutes: here, timeZone: 'Asia/Dubai'), isNot(contains('Dubai')));
    final abroad = visitTime(from, to, utcOffsetMinutes: here == 240 ? 180 : 240, timeZone: 'Asia/Dubai');
    expect(abroad, contains(here == 240 ? '00:30 – 01:00 (Dubai)' : '01:30 – 02:00 (Dubai)'));
    expect(abroad, contains('17 Dec'));
  });
}
