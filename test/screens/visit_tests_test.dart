import 'package:care_track_client_mobile/controllers/diagnostics/visit_tests_controller.dart';
import 'package:care_track_client_mobile/enums/identity/user_type.dart';
import 'package:care_track_client_mobile/models/identity/session_user.dart';
import 'package:care_track_client_mobile/widgets/common/status/status_chip.dart';
import 'package:care_track_client_mobile/widgets/diagnostics/review_result_sheet.dart';
import 'package:care_track_client_mobile/widgets/diagnostics/tests_section.dart';
import 'package:care_track_client_mobile/widgets/files/picture_thumbnail.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import '../support/api_harness.dart';
import '../support/pictures.dart';
import '../support/test_order_json.dart';
import '../support/visit_screens.dart';
import '../support/visit_server.dart';

const _nurse = SessionUser(userId: 'u3', name: 'Nora Nurse', userType: UserType.nurse, username: 'nora');
const _otherDoctor = SessionUser(userId: 'u9', name: 'Omar Next', userType: UserType.doctor, username: 'omar');
const _note = 'Eat less sugar';

VisitServer visitWith(List<Map<String, dynamic>> tests) => VisitServer(session: sessionJson())..tests = tests;

Future<FakeServer> pumpTests(WidgetTester tester, VisitServer visit, {SessionUser user = doctor}) =>
    pumpVisit(tester, visit, user: user, permissions: testDoctorPermissions);

Finder inSection(Finder matching) => find.descendant(of: find.byType(TestsSection), matching: matching);
Finder inSheet(Finder matching) => find.descendant(of: find.byType(ReviewResultSheet), matching: matching);

Future<void> openReview(WidgetTester tester) async {
  await tester.tap(filled('Review result'));
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  setUpAll(setUpPictures);

  testWidgets('before the visit starts it says when tests can be ordered', (tester) async {
    await pumpTests(tester, VisitServer());
    expect(find.text('You can order tests once the visit has started.'), findsOneWidget);
    expect(filled('Order tests'), findsNothing);
  });

  testWidgets('a value shows its number, unit, range and the comparison in words with an icon', (tester) async {
    final values = [
      resultValueJson(),
      resultValueJson(name: 'Iron', number: 4, comparison: 'INSIDE'),
      resultValueJson(name: 'Zinc', number: 0.000125, low: 1, high: null, comparison: 'BELOW'),
      resultValueJson(name: 'Virus', number: null, text: 'Negative', low: null, high: null, comparison: 'NOT_COMPARED'),
    ];
    await pumpTests(
      tester,
      visitWith([
        testOrderJson(
          status: 'RESULTED',
          resultState: 'WAITING_FOR_REVIEW',
          results: [testResultJson(values: values, isUrgent: true)],
        ),
      ]),
    );
    for (final text in [
      '7.25 mmol/L',
      'Range: 3.9 to 5.6 mmol/L',
      '0.000125 mmol/L',
      'Range: 1 mmol/L or more',
      'Negative',
      'No range',
      'Urgent result',
      'To review',
      'Question: Diabetes?',
    ]) {
      expect(
        inSection(find.text(text)),
        text.startsWith('Range: 3.9') ? findsNWidgets(2) : findsOneWidget,
        reason: text,
      );
    }
    for (final (label, icon) in [
      ('Above the range', Icons.arrow_upward_rounded),
      ('Inside the range', Icons.check_rounded),
      ('Below the range', Icons.arrow_downward_rounded),
      ('Not compared', Icons.remove_rounded),
    ]) {
      final chip = find.widgetWithText(StatusChip, label);
      expect(
        find.descendant(of: chip, matching: find.byIcon(icon)),
        findsOneWidget,
        reason: label,
      );
    }
    expect(find.textContaining(RegExp('normal', caseSensitive: false)), findsNothing);
  });

  testWidgets('earlier versions of a corrected result open', (tester) async {
    await pumpTests(
      tester,
      visitWith([
        testOrderJson(
          status: 'RESULTED',
          resultState: 'CORRECTING',
          results: [
            testResultJson(version: 2, correctionReason: 'Wrong sample'),
            testResultJson(values: [resultValueJson(number: 99)], reviewed: true),
          ],
        ),
      ]),
    );
    expect(find.text('Corrected, to review'), findsOneWidget);
    expect(find.text('Corrected: Wrong sample'), findsOneWidget);
    expect(find.text('99 mmol/L'), findsNothing);
    await tester.tap(find.text('Show earlier versions'));
    await tester.pumpAndSettle();
    expect(find.text('Earlier version. A correction replaced it.'), findsOneWidget);
    expect(find.text('99 mmol/L'), findsOneWidget);
    await tester.tap(find.text('Hide earlier versions'));
    await tester.pumpAndSettle();
    expect(find.text('99 mmol/L'), findsNothing);
  });

  testWidgets('the pictures show under the report, in earlier versions too, and in the review', (tester) async {
    Map<String, dynamic> scan(int version, List<Map<String, dynamic>> files) =>
        testResultJson(version: version, values: const [], findings: 'Clear', conclusion: 'No change', files: files);
    final server = await pumpTests(
      tester,
      visitWith([
        testOrderJson(
          status: 'RESULTED',
          resultState: 'CORRECTING',
          results: [
            scan(2, [testFileJson('new'), testFileJson('doc', contentType: 'application/pdf')]),
            scan(1, [testFileJson('old')]),
          ],
        ),
      ]),
    );
    await drawPictures(tester);
    List<String> opened() => [
      for (final r in server.requests)
        if (r.path.contains('/files/')) r.path,
    ];
    expect(opened(), ['$testPath/files/new']);
    expect(find.text('Save PDF'), findsOneWidget);
    await tester.tap(find.text('Show earlier versions'));
    await tester.pumpAndSettle();
    await drawPictures(tester);
    expect(opened(), ['$testPath/files/new', '$testPath/files/old']);
    await openReview(tester);
    await drawPictures(tester);
    expect(inSheet(find.byType(PictureThumbnail)), findsOneWidget);
  });

  testWidgets('a list that failed to load says so and never looks empty', (tester) async {
    final visit = visitWith([testOrderJson()])..refuse['GET $testsPath'] = const Failure(500, 'INTERNAL_ERROR');
    await pumpTests(tester, visit);
    expect(find.text('No tests ordered yet'), findsNothing);
    visit.refuse.clear();
    await tester.tap(inSection(find.text('Try again')));
    await tester.pumpAndSettle();
    expect(find.text('Blood sugar'), findsOneWidget);
  });

  testWidgets('a failed reload over an empty list does not say that nothing was ordered', (tester) async {
    final visit = visitWith([]);
    await pumpTests(tester, visit);
    expect(find.text('No tests ordered yet'), findsOneWidget);
    visit.refuse['GET $testsPath'] = const Failure(500, 'INTERNAL_ERROR');
    ProviderScope.containerOf(tester.element(find.byType(TestsSection))).invalidate(visitTestsProvider('s1'));
    await tester.pumpAndSettle();
    expect(find.text('No tests ordered yet'), findsNothing);
    expect(inSection(find.text('Try again')), findsOneWidget);
  });

  testWidgets('a nurse reads the tests and changes nothing', (tester) async {
    await pumpVisit(tester, visitWith([testOrderJson(id: 'to2'), waitingTestJson()]), user: _nurse);
    expect(find.text('7.25 mmol/L'), findsOneWidget);
    for (final label in ['Order tests', 'Review result', 'Cancel test']) {
      expect(find.text(label), findsNothing, reason: label);
    }
  });

  testWidgets('another doctor of the care team reviews, but neither orders nor cancels', (tester) async {
    await pumpTests(tester, visitWith([testOrderJson(id: 'to2'), waitingTestJson()]), user: _otherDoctor);
    expect(find.text('Review result'), findsOneWidget);
    expect(find.text('Order tests'), findsNothing);
    expect(find.text('Cancel test'), findsNothing);
  });

  testWidgets('cancels a waiting test with a reason', (tester) async {
    final server = await pumpTests(tester, visitWith([testOrderJson()]));
    await tapLast(tester, 'Cancel test');
    expect(tester.widget<FilledButton>(filled('Cancel test')).onPressed, isNull);
    expect(find.text('Cancel Blood sugar?'), findsOneWidget);
    await tester.enterText(find.widgetWithText(TextField, 'Reason'), ' Done elsewhere ');
    await tester.pumpAndSettle();
    await tester.tap(filled('Cancel test'));
    await tester.pumpAndSettle();
    expect(server.lastTo(cancelTestPath).data, {'reason': 'Done elsewhere'});
    expect(find.text('Test cancelled.'), findsOneWidget);
    expect(find.text('Cancelled'), findsOneWidget);
    expect(find.text('Reason (Lina Lab): Done elsewhere'), findsOneWidget);
  });

  testWidgets('a test started meanwhile cannot be cancelled; the reason stays and the list is read again', (
    tester,
  ) async {
    final visit = visitWith([testOrderJson()]);
    await pumpTests(tester, visit);
    await tapLast(tester, 'Cancel test');
    await tester.enterText(find.widgetWithText(TextField, 'Reason'), 'Not needed');
    await tester.pumpAndSettle();
    visit
      ..tests = [testOrderJson(status: 'STARTED')]
      ..refuse['POST $cancelTestPath'] = const Failure(409, 'TEST_ORDER_STATE_INVALID');
    await tester.tap(filled('Cancel test'));
    await tester.pumpAndSettle();
    expect(find.text('This test changed meanwhile. The latest is now shown.'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Not needed'), findsOneWidget);
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(inSection(find.text('Started')), findsOneWidget);
    expect(find.text('Cancel test'), findsNothing);
  });

  testWidgets('reviews the version read, with a note for the patient', (tester) async {
    final server = await pumpTests(tester, visitWith([waitingTestJson(version: 3)]));
    await openReview(tester);
    expect(inSheet(find.text('7.25 mmol/L')), findsOneWidget);
    await tester.enterText(inSheet(find.byType(TextField)), ' $_note ');
    await tester.tap(filled('Mark as reviewed'));
    await tester.pumpAndSettle();
    expect(server.lastTo(reviewTestPath).data, {'version': 3, 'note': _note});
    expect(find.text('Reviewed. The patient can now read the result.'), findsOneWidget);
    expect(find.text('Reviewed'), findsOneWidget);
    expect(find.text(_note), findsOneWidget);
    expect(find.text('Review result'), findsNothing);
  });

  testWidgets('a review without a note sends none', (tester) async {
    final server = await pumpTests(tester, visitWith([waitingTestJson()]));
    await openReview(tester);
    await tester.tap(filled('Mark as reviewed'));
    await tester.pumpAndSettle();
    expect(server.lastTo(reviewTestPath).data, {'version': 1});
  });

  testWidgets('corrected meanwhile: the note stays, and is sent for the new result only once the doctor read it', (
    tester,
  ) async {
    final visit = visitWith([waitingTestJson()]);
    final server = await pumpTests(tester, visit);
    await openReview(tester);
    await tester.enterText(inSheet(find.byType(TextField)), _note);
    visit
      ..tests = [
        testOrderJson(
          status: 'RESULTED',
          resultState: 'WAITING_FOR_REVIEW',
          results: [
            testResultJson(version: 2, values: [resultValueJson(number: 5)]),
            testResultJson(),
          ],
        ),
      ]
      ..refuse['POST $reviewTestPath'] = const Failure(409, 'VERSION_CONFLICT');
    await tester.tap(filled('Mark as reviewed'));
    await tester.pumpAndSettle();
    expect(
      inSheet(find.text('This result was corrected meanwhile. Read the new one before you review it.')),
      findsOneWidget,
    );
    expect(inSheet(find.text('5 mmol/L')), findsOneWidget);
    expect(inSheet(find.text('7.25 mmol/L')), findsNothing);
    expect(find.widgetWithText(TextField, _note), findsOneWidget);

    expect(find.text('This result was corrected after you started the note. Read it again.'), findsOneWidget);
    expect(tester.widget<FilledButton>(filled('Mark as reviewed')).onPressed, isNull);

    visit.refuse.clear();
    // Closing and opening again does not count as reading it.
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    await openReview(tester);
    expect(tester.widget<FilledButton>(filled('Mark as reviewed')).onPressed, isNull);
    await tester.ensureVisible(find.text('I have read it'));
    await tester.tap(find.text('I have read it'));
    await tester.pumpAndSettle();
    expect(find.text('I have read it'), findsNothing);
    await tester.tap(filled('Mark as reviewed'));
    await tester.pumpAndSettle();
    expect(server.lastTo(reviewTestPath).data, {'version': 2, 'note': _note});
  });

  testWidgets('reviewed by a colleague meanwhile: it says so, the note stays and nothing more can be sent', (
    tester,
  ) async {
    final visit = visitWith([waitingTestJson()]);
    await pumpTests(tester, visit);
    await openReview(tester);
    await tester.enterText(inSheet(find.byType(TextField)), _note);
    visit
      ..tests = [reviewedTestJson(note: 'Come back in May')]
      ..refuse['POST $reviewTestPath'] = const Failure(409, 'TEST_RESULT_REVIEWED');
    await tester.tap(filled('Mark as reviewed'));
    await tester.pumpAndSettle();
    expect(find.text('Another doctor already reviewed this result.'), findsOneWidget);
    expect(inSheet(find.text('Come back in May')), findsOneWidget);
    expect(find.widgetWithText(TextField, _note), findsOneWidget);
    expect(tester.widget<FilledButton>(filled('Mark as reviewed')).onPressed, isNull);
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.text('Reviewed'), findsOneWidget);
  });

  testWidgets('offline, the note stays, also when the sheet is closed and opened again', (tester) async {
    final visit = visitWith([waitingTestJson()]);
    await pumpTests(tester, visit);
    await openReview(tester);
    await tester.enterText(inSheet(find.byType(TextField)), _note);
    visit.offline = true;
    await tester.tap(filled('Mark as reviewed'));
    await tester.pumpAndSettle();
    expect(find.textContaining('You are offline'), findsOneWidget);
    visit.offline = false;
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    await openReview(tester);
    expect(find.widgetWithText(TextField, _note), findsOneWidget);
  });
}
