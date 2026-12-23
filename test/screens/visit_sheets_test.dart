import 'package:care_track_client_mobile/constants/permission_codes.dart';
import 'package:care_track_client_mobile/constants/texts/history_texts.dart';
import 'package:care_track_client_mobile/enums/care/family_relative_type.dart';
import 'package:care_track_client_mobile/enums/care/history_kind.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import '../support/api_harness.dart';
import '../support/test_order_json.dart';
import '../support/visit_screens.dart';
import '../support/visit_server.dart';

VisitServer openVisit() => VisitServer(
  session: sessionJson(),
  rooms: [roomJson(status: 'CHECKED_IN')],
);

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<void> writeSummary(WidgetTester tester, String text) async {
    await tester.tap(filled('Finish visit'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), text);
    await tester.pumpAndSettle();
  }

  testWidgets('finishing sends the summary with the version and leaves the visit read-only', (tester) async {
    final server = await pumpVisit(tester, openVisit());
    await writeSummary(tester, ' Rest for two days ');
    await tapLast(tester, 'Finish visit');
    expect(server.lastTo(completePath).data, {'summary': 'Rest for two days', 'expectedVersion': 0});
    expect(find.text('Visit finished. The patient can now read the summary.'), findsOneWidget);
    expect(find.text('Rest for two days'), findsOneWidget);
    expect(find.text('Finish visit'), findsNothing);
    expect(find.text('Add treatment'), findsNothing);
  });

  testWidgets('a version conflict keeps the summary and the next try carries the latest version', (tester) async {
    final visit = openVisit();
    final server = await pumpVisit(tester, visit);
    await writeSummary(tester, 'Rest');
    visit
      ..session = sessionJson(version: 5)
      ..refuse['POST $completePath'] = const Failure(409, 'VERSION_CONFLICT');
    await tapLast(tester, 'Finish visit');
    expect(find.text('This changed meanwhile. The latest version is now shown.'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Rest'), findsOneWidget);
    visit.refuse.clear();
    await tapLast(tester, 'Finish visit');
    expect(server.lastTo(completePath).data, {'summary': 'Rest', 'expectedVersion': 5});
  });

  testWidgets('offline, the visit stays, the action says so, and the summary survives closing the sheet', (
    tester,
  ) async {
    // With a test, because an empty list that fails to load again says so too.
    final visit = openVisit()..tests = [testOrderJson()];
    await pumpVisit(tester, visit);
    await writeSummary(tester, 'Rest');
    visit.offline = true;
    await tapLast(tester, 'Finish visit');
    expect(find.textContaining('You are offline'), findsOneWidget);
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.text('Rana Patient'), findsOneWidget);
    expect(filled('Finish visit'), findsOneWidget);

    await tester.fling(find.text('Rana Patient'), const Offset(0, 1500), 3000);
    await tester.pumpAndSettle();
    expect(find.text('Rana Patient'), findsOneWidget, reason: 'a failed refresh keeps what was loaded');
    expect(find.textContaining('You are offline'), findsOneWidget);

    await tester.tap(filled('Finish visit'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextField, 'Rest'), findsOneWidget);
  });

  testWidgets('adds a treatment from the active ones; a refusal keeps everything typed', (tester) async {
    final visit = openVisit()..refuse['POST $treatmentsPath'] = const Failure(409, 'TREATMENT_TYPE_INACTIVE');
    final server = await pumpVisit(tester, visit);
    await tester.tap(filled('Add treatment'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Choose a treatment'));
    await tester.pumpAndSettle();
    expect(server.lastTo(typesPath).queryParameters, {'page': 0, 'pageSize': 20, 'status': 'ACTIVE'});
    final before = server.requests.where((r) => r.path == typesPath).length;
    await tester.enterText(find.byType(TextField).last, 'wo');
    await tester.pump(const Duration(milliseconds: 100));
    await tester.enterText(find.byType(TextField).last, 'wound');
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(server.requests.where((r) => r.path == typesPath).length, before + 1, reason: 'one search per pause');
    expect(server.lastTo(typesPath).queryParameters['q'], 'wound');
    await tester.tap(find.text('Wound care'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, 'What was done'), 'Cleaned');
    await tester.enterText(find.widgetWithText(TextField, 'Outcome'), 'Good');
    await tester.pumpAndSettle();
    await tapLast(tester, 'Add treatment');
    expect(find.text('This treatment is no longer offered.'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Cleaned'), findsOneWidget);

    visit.refuse.clear();
    await tapLast(tester, 'Add treatment');
    final keys = [
      for (final r in server.requests)
        if (r.method == 'POST' && r.path == treatmentsPath) r.headers['Idempotency-Key'],
    ];
    expect(keys, hasLength(2));
    expect(keys.first, isNotNull);
    expect(keys.last, keys.first, reason: 'a second try is recognised as the same treatment');
    expect(server.lastTo(treatmentsPath).data, {
      'treatmentTypeId': 'tt1',
      'description': 'Cleaned',
      'outcome': 'Good',
      'expectedSessionVersion': 0,
    });
    expect(find.text('Treatment added.'), findsOneWidget);
    expect(find.text('Cleaned'), findsOneWidget);
    expect(find.text('No treatments recorded yet'), findsNothing);
  });

  testWidgets('hands over to the doctor now in the room, then only reads', (tester) async {
    final visit = openVisit();
    final server = await pumpVisit(tester, visit);
    await tester.tap(find.text('Hand over'));
    await tester.pumpAndSettle();
    expect(find.textContaining('at work and free'), findsOneWidget);
    visit.candidates = [
      {'clinicianId': 'u9', 'name': 'Omar Next'},
    ];
    await tester.tap(find.text('Check again'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Omar Next'));
    await tester.enterText(find.byType(TextField), 'End of my shift');
    await tester.pumpAndSettle();
    await tapLast(tester, 'Hand over');
    expect(server.lastTo(handoverPath).data, {
      'incomingClinicianId': 'u9',
      'reason': 'End of my shift',
      'expectedVersion': 0,
    });
    expect(find.text('Visit handed over to Omar Next.'), findsOneWidget);
    expect(find.text('Finish visit'), findsNothing);
    expect(find.text('Check out'), findsOneWidget, reason: 'the first doctor still has to leave the room');
  });

  testWidgets('asks a free colleague, stays responsible, and takes the request back', (tester) async {
    final visit = openVisit()
      ..freeDoctors = [
        {'clinicianId': 'u9', 'name': 'Omar Next'},
      ];
    final server = await pumpVisit(tester, visit);
    await tester.tap(find.text('Hand over'));
    await tester.pumpAndSettle();
    expect(find.text('At work and free: is asked first'), findsOneWidget);
    await tester.tap(find.text('Omar Next'));
    await tester.enterText(find.byType(TextField), ' I feel ill ');
    await tester.pumpAndSettle();
    await tapLast(tester, 'Ask to take over');
    expect(server.lastTo(askTakeoverPath).data, {'doctorId': 'u9', 'reason': 'I feel ill', 'expectedVersion': 0});
    expect(find.text('Omar Next was asked to take over.'), findsOneWidget);
    expect(find.text('Waiting for Omar Next to answer'), findsOneWidget);
    expect(find.text('Hand over'), findsNothing);
    expect(filled('Finish visit'), findsOneWidget, reason: 'the first doctor stays responsible until the answer');

    await tapLast(tester, 'Withdraw request');
    expect(find.text('Request withdrawn.'), findsOneWidget);
    expect(find.text('Waiting for Omar Next to answer'), findsNothing);
    expect(find.text('Hand over'), findsOneWidget);
  });

  testWidgets('the doctor asked takes over the visit and the room', (tester) async {
    final visit = VisitServer(
      session: sessionJson(clinicianId: 'u7', clinicianName: 'Sara First'),
      rooms: [],
    )..takeover = takeoverJson(doctorId: 'u2', doctorName: 'Dana Doctor');
    final server = await pumpVisit(tester, visit);
    expect(find.text('Sara First asks you to take over this visit'), findsOneWidget);
    expect(find.text('I feel ill'), findsOneWidget);
    expect(find.text('Finish visit'), findsNothing);
    await tapLast(tester, 'Take over');
    expect(server.lastTo('$answerTakeoverPath/accept').method, 'POST');
    expect(find.text('You are now responsible for this visit.'), findsOneWidget);
    expect(find.text('Take over'), findsNothing);
    expect(filled('Finish visit'), findsOneWidget);
    expect(find.text('Check out'), findsOneWidget, reason: 'the room moved too');
  });

  testWidgets('an answer to a request taken back meanwhile says so and shows what is true', (tester) async {
    final visit = VisitServer(
      session: sessionJson(clinicianId: 'u7', clinicianName: 'Sara First'),
      rooms: [],
    )..takeover = takeoverJson(doctorId: 'u2', doctorName: 'Dana Doctor');
    await pumpVisit(tester, visit);
    visit
      ..takeover = null
      ..refuse['POST $answerTakeoverPath/decline'] = const Failure(409, 'TAKEOVER_STATE_INVALID');
    await tapLast(tester, "Can't take over");
    expect(find.text('This request is no longer waiting.'), findsOneWidget);
    expect(find.text("Can't take over"), findsNothing);
  });

  testWidgets('a new history entry appears first', (tester) async {
    final server = await pumpVisit(tester, openVisit());
    await tester.tap(find.text('Add to history'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, 'Condition'), 'Hay fever');
    await tester.pumpAndSettle();
    await tapLast(tester, 'Add to history');
    expect(server.lastTo(medicalPath).data, {
      'condition': 'Hay fever',
      'description': null,
      'onsetDate': null,
      'status': 'ACTIVE',
    });
    expect(tester.getTopLeft(find.text('Hay fever')).dy, lessThan(tester.getTopLeft(find.text('Asthma')).dy));
  });

  testWidgets('a family entry sent again after a lost answer keeps its key, and other content gets its own', (
    tester,
  ) async {
    final visit = openVisit();
    final server = await pumpVisit(tester, visit);
    await tester.tap(find.text('Add to history'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(HistoryTexts.kinds[HistoryKind.family]!).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text(HistoryTexts.relatives[FamilyRelativeType.parent]!).last);
    await tester.enterText(find.widgetWithText(TextField, 'Condition'), 'Asthma');
    await tester.pumpAndSettle();
    visit.offline = true;
    await tapLast(tester, 'Add to history');
    await tapLast(tester, 'Add to history');
    await tester.enterText(find.widgetWithText(TextField, 'Condition'), 'Diabetes');
    await tester.pumpAndSettle();
    await tapLast(tester, 'Add to history');
    final keys = [
      for (final r in server.requests)
        if (r.method == 'POST' && r.path == familyPath) r.headers[PermissionCodes.idempotencyHeader],
    ];
    expect(keys, hasLength(3));
    expect(keys[0], isNotNull);
    expect(keys[1], keys[0]);
    expect(keys[2], isNot(keys[0]));
  });

  testWidgets('a double tap finishes once', (tester) async {
    final server = await pumpVisit(tester, openVisit());
    await writeSummary(tester, 'Rest');
    await tester.tap(find.text('Finish visit').last);
    await tester.tap(find.text('Finish visit').last);
    await tester.pumpAndSettle();
    expect(server.requests.where((r) => r.path == completePath), hasLength(1));
  });
}
