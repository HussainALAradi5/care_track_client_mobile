import 'package:care_track_client_mobile/constants/texts/prescription_texts.dart';
import 'package:care_track_client_mobile/constants/texts/visit_place_texts.dart';
import 'package:care_track_client_mobile/l10n/texts.dart';
import 'package:care_track_client_mobile/utilities/text/isolate.dart';
import 'package:care_track_client_mobile/utilities/time/dates.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  tearDown(() => useTexts(const Locale('en')));

  test('English stays as it is', () {
    useTexts(const Locale('en'));
    expect(isolate('17 g/dL'), '17 g/dL');
    expect(listSeparator, ', ');
    expect(VisitPlaceTexts.plannedRoom('Room 1'), 'Room 1 (planned)');
  });

  test('in Arabic a dose, a name and a date each keep their own order', () {
    useTexts(const Locale('ar'));
    expect(isolate('17 g/dL'), '\u206817 g/dL\u2069');
    expect(PrescriptionTexts.instructions('1 tablet', 'Mouth', 'Daily'), startsWith('\u20681 tablet\u2069 · '));
    expect(calendarDay(DateTime(1990, 2, 3)), startsWith('\u20683 '));
    expect(PrescriptionTexts.supply(3, 10), isNot(contains('Amount')));
  });

  test('Arabic has its own comma in lists and dates', () {
    useTexts(const Locale('ar'));
    expect(listSeparator, '، ');
    expect(shortDateTime(DateTime(2026, 12, 24, 9, 5)), isNot(contains(',')));
  });
}
