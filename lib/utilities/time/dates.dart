import 'package:flutter/material.dart' show TimeOfDay;
import 'package:intl/intl.dart';

import '../../l10n/texts.dart';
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

/// "Tue, 4 Nov · 09:30 – 10:00" in the device's locale and time zone.
String visitTime(DateTime startsAt, DateTime endsAt) {
  final time = DateFormat.Hm();
  return isolate('${_written('EEE, d MMM', startsAt)} · ${time.format(startsAt)} – ${time.format(endsAt)}');
}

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

/// '08:30': a time of day, always 24-hour.
String hourMinute(TimeOfDay time) => '${_twoDigits(time.hour)}:${_twoDigits(time.minute)}';
