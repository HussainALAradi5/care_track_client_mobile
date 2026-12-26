import 'package:flutter/material.dart' show TimeOfDay;
import 'package:intl/intl.dart';

import '../../l10n/texts.dart';
import '../../models/care/time_slot.dart';
import '../text/isolate.dart';

DateTime startOfDay(DateTime date) => DateTime(date.year, date.month, date.day);

bool isSameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;

/// '2026-11-05': a calendar day as the server's LocalDate reads it.
String isoDay(DateTime value) =>
    '${value.year.toString().padLeft(4, '0')}-${_twoDigits(value.month)}-${_twoDigits(value.day)}';

String _twoDigits(int value) => value.toString().padLeft(2, '0');

/// Arabic has its own comma.
String _written(String pattern, DateTime value) {
  final text = DateFormat(pattern).format(value);
  return texts.localeName == 'ar' ? text.replaceAll(',', '،') : text;
}

/// The moment on a clock that is [utcOffsetMinutes] ahead of UTC; only its day and time of day mean something.
DateTime onClock(DateTime moment, int utcOffsetMinutes) => moment.toUtc().add(Duration(minutes: utcOffsetMinutes));

/// "Tue, 4 Nov · 09:30 – 10:00" in the device's locale. With the hospital's offset it is the time on the hospital's
/// clock, and [timeZone] is named when this device's clock differs; without one, the device's time. Without an end, only
/// the start is written.
String visitTime(DateTime startsAt, DateTime? endsAt, {int? utcOffsetMinutes, String? timeZone}) {
  final time = DateFormat.Hm();
  final offset = utcOffsetMinutes ?? startsAt.toLocal().timeZoneOffset.inMinutes;
  final from = onClock(startsAt, offset);
  final end = endsAt == null ? '' : ' – ${time.format(onClock(endsAt, offset))}';
  final text = '${_written('EEE, d MMM', from)} · ${time.format(from)}$end';
  final zone = timeZone == null ? null : otherZoneName(timeZone, offset, startsAt);
  return isolate(zone == null ? text : '$text ($zone)');
}

/// A chosen time on the hospital's clock, as [visitTime] writes it.
String slotTime(TimeSlot slot, String? timeZone) => visitTime(
  slot.startsAt,
  slot.endsAt,
  utcOffsetMinutes: slot.clock.difference(onClock(slot.startsAt, 0)).inMinutes,
  timeZone: timeZone,
);

/// "Dubai" from "Asia/Dubai" when the hospital's clock differs from this device's at that moment, else null.
String? otherZoneName(String timeZone, int utcOffsetMinutes, DateTime at) =>
    at.toLocal().timeZoneOffset.inMinutes == utcOffsetMinutes ? null : timeZone.split('/').last.replaceAll('_', ' ');

String shortDateTime(DateTime value) => isolate(_written('d MMM, HH:mm', value));

/// '3 Mar – 5 Mar 2026', or one day when they are the same.
String dayRange(DateTime start, DateTime end) {
  final last = DateFormat('d MMM y').format(end);
  return isolate(isSameDay(start, end) ? last : '${DateFormat('d MMM').format(start)} – $last');
}

/// '16:30': a clock time, always 24-hour.
String timeOfDayLabel(DateTime value) => DateFormat.Hm().format(value);

/// 'Mon': a short weekday.
String weekdayLabel(DateTime value) => DateFormat('EEE').format(value);

/// 'Thu, 5 Nov 2026' in the device's locale (a picked day in a form).
String longDate(DateTime value) => isolate(_written('EEE, d MMM y', value));

/// '3 Feb 1990': a calendar day such as a date of birth.
String calendarDay(DateTime value) => isolate(DateFormat('d MMM y').format(value));

/// '3 Feb 2026 · 16:30', with ' (Dubai)' behind it when [zone] is given. One value, so Arabic keeps the day first.
String dayAndTime(DateTime value, {String? zone}) {
  final text = '${DateFormat('d MMM y').format(value)} · ${timeOfDayLabel(value)}';
  return isolate(zone == null ? text : '$text (${isolate(zone)})');
}

/// '08:30': a time of day, always 24-hour.
String hourMinute(TimeOfDay time) => '${_twoDigits(time.hour)}:${_twoDigits(time.minute)}';
