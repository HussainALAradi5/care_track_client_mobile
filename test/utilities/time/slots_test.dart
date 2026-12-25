import 'package:care_track_client_mobile/models/care/booking_day.dart';
import 'package:care_track_client_mobile/models/care/booking_options.dart';
import 'package:care_track_client_mobile/models/care/open_time.dart';
import 'package:care_track_client_mobile/utilities/time/dates.dart';
import 'package:care_track_client_mobile/utilities/time/slots.dart';
import 'package:flutter_test/flutter_test.dart';

BookingOptions options(List<(String, String)> open, {bool is24Hours = false}) => BookingOptions(
  price: 0,
  timeZone: 'Asia/Bahrain',
  is24Hours: is24Hours,
  days: const [],
  openTimes: [for (final (from, to) in open) OpenTime(startsAt: DateTime.parse(from), endsAt: DateTime.parse(to))],
);

List<String> labels(BookingOptions options, String day, int minutes, {int offset = 180}) => [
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
    final all = labels(options([('2026-12-15T21:00:00Z', '2026-12-29T21:00:00Z')], is24Hours: true), '2026-12-16', 30);
    expect((all.first, all.last), ('08:00', '19:30'));
  });

  test("uses the hospital's clock, not the device's", () {
    final open = options([('2026-12-16T04:00:00Z', '2026-12-16T05:00:00Z')]);
    expect(labels(open, '2026-12-16', 60, offset: 240), ['08:00']);
    expect(labels(open, '2026-12-16', 60), ['07:00']);
  });

  test('flags starts that are not after now as past', () {
    final slots = daySlots(
      options([('2026-12-16T05:00:00Z', '2026-12-16T06:00:00Z')]),
      const BookingDay(date: '2026-12-16', utcOffsetMinutes: 180),
      15,
      DateTime.utc(2026, 12, 16, 5, 15),
    );
    expect(slots.map((s) => s.past), [true, true, false, false]);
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
