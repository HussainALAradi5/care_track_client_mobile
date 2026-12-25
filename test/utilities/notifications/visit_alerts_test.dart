import 'package:care_track_client_mobile/l10n/texts.dart';
import 'package:care_track_client_mobile/models/care/coming_reminder.dart';
import 'package:care_track_client_mobile/models/notifications/visit_alert_target.dart';
import 'package:care_track_client_mobile/utilities/notifications/visit_alerts.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_phone_alerts.dart';

ComingReminder reminder({bool isDayBefore = true, String? child, int? offset}) => ComingReminder.fromJson({
  ...reminderJson(isDayBefore: isDayBefore, child: child),
  'utcOffsetMinutes': offset ?? DateTime.utc(2027, 1, 7, 7).toLocal().timeZoneOffset.inMinutes,
});

String clock(int offset) {
  final time = DateTime.utc(2027, 1, 7, 7).add(Duration(minutes: offset));
  return '${'${time.hour}'.padLeft(2, '0')}:${'${time.minute}'.padLeft(2, '0')}';
}

void main() {
  final here = DateTime.utc(2027, 1, 7, 7).toLocal().timeZoneOffset.inMinutes;
  tearDown(() => useTexts(const Locale('en')));

  test('says when, and nothing about whom or where', () {
    expect(visitAlert(reminder(), 'u1').body, 'You have a visit tomorrow at ${clock(here)}.');
    expect(
      visitAlert(reminder(isDayBefore: false), 'u1').body,
      'You have a visit in two days, at ${clock(here)}. You can still move or cancel it.',
    );
    expect(
      visitAlert(reminder(child: 'c1'), 'u1').body,
      'A child you look after has a visit tomorrow at ${clock(here)}.',
    );
  });

  test('names the hospital clock when the phone has another one', () {
    expect(
      visitAlert(reminder(offset: here + 60), 'u1').body,
      'You have a visit tomorrow at ${clock(here + 60)} (hospital time).',
    );
  });

  test('is in the language of the app', () {
    useTexts(const Locale('ar'));
    expect(visitAlert(reminder(), 'u1').body, contains('زيارة غدًا'));
    expect(visitAlert(reminder(), 'u1').body, contains(clock(here)));
  });

  test('both reminders of a visit have numbers of their own that the phone can keep', () {
    final (first, second) = (visitAlert(reminder(isDayBefore: false), 'u1').id, visitAlert(reminder(), 'u1').id);
    expect(first, isNot(second));
    expect(visitAlert(reminder(), 'u1').id, second);
    expect(second, lessThan(1 << 31));
  });

  test('a tapped alert says whose it was; one that cannot be read opens nothing', () {
    final target = VisitAlertTarget.fromPayload(visitAlert(reminder(child: 'c1'), 'u1').payload)!;
    expect((target.personId, target.hospitalId, target.childId), ('u1', 'h2', 'c1'));
    expect(VisitAlertTarget.fromPayload('?'), isNull);
    expect(VisitAlertTarget.fromPayload('{}'), isNull);
  });
}
