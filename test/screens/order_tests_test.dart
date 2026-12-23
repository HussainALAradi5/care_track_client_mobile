import 'package:care_track_client_mobile/widgets/diagnostics/order/order_tests_form.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import '../support/api_harness.dart';
import '../support/test_order_json.dart';
import '../support/visit_screens.dart';
import '../support/visit_server.dart';

Future<FakeServer> pumpTests(WidgetTester tester, VisitServer visit) =>
    pumpVisit(tester, visit, permissions: testDoctorPermissions);

Future<void> openForm(WidgetTester tester) async {
  await tester.tap(filled('Order tests'));
  await tester.pumpAndSettle();
}

Future<void> addTest(WidgetTester tester, String name) async {
  await tester.tap(find.textContaining(RegExp('^Add (a|another) test\$')));
  await tester.pumpAndSettle();
  await tester.tap(find.widgetWithText(ListTile, name));
  await tester.pumpAndSettle();
}

Future<void> writeOne(WidgetTester tester) async {
  await openForm(tester);
  await addTest(tester, 'Blood sugar');
  await tester.enterText(find.widgetWithText(TextField, 'What do you want to know?'), 'Diabetes?');
  await tester.pumpAndSettle();
}

Future<void> checkList(WidgetTester tester) async {
  await tester.tap(filled('Check the list'));
  await tester.pumpAndSettle();
}

/// The last step's own button.
Future<void> confirm(WidgetTester tester) async {
  await tester.tap(find.descendant(of: find.byType(OrderTestsForm), matching: filled('Order tests')));
  await tester.pumpAndSettle();
}

List<RequestOptions> sentTo(FakeServer server) => [
  for (final r in server.requests)
    if (r.method == 'POST' && r.path == testsPath) r,
];

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  for (final status in ['IN_PROGRESS', 'COMPLETED']) {
    testWidgets('orders tests after checking the list, visit $status', (tester) async {
      final server = await pumpTests(
        tester,
        VisitServer(
          session: sessionJson(status: status, summary: 'Rest'),
        ),
      );
      expect(find.text('No tests ordered yet'), findsOneWidget);
      await writeOne(tester);
      expect(server.lastTo(testTypesPath).queryParameters, {'page': 0, 'pageSize': 20});
      await addTest(tester, 'Chest X-ray');
      await tester.tap(find.widgetWithText(ChoiceChip, 'Urgent').last);
      await tester.pumpAndSettle();

      await checkList(tester);
      expect(sentTo(server), isEmpty, reason: 'nothing is sent before the list is confirmed');
      for (final text in [
        'Laboratory · Routine',
        'Before the test: Do not eat for 8 hours',
        'Imaging · Urgent',
        'No preparation written for this test.',
        'Question: Diabetes?',
      ]) {
        expect(find.text(text), findsOneWidget, reason: text);
      }

      await confirm(tester);
      final sent = sentTo(server).single;
      expect(sent.headers['Idempotency-Key'], isNotNull);
      expect(sent.data, {
        'tests': [
          {'testTypeId': 'type1', 'priority': 'ROUTINE'},
          {'testTypeId': 'type2', 'priority': 'URGENT'},
        ],
        'question': 'Diabetes?',
      });
      expect(find.byType(OrderTestsForm), findsNothing);
      expect(find.text('Tests ordered.'), findsOneWidget);
      expect(find.text('Ordered'), findsNWidgets(2));
      expect(find.text('Chest X-ray'), findsOneWidget);
    });
  }

  testWidgets('it needs a test and a question, and a test goes on the list once', (tester) async {
    await pumpTests(tester, VisitServer(session: sessionJson()));
    await openForm(tester);
    expect(tester.widget<FilledButton>(filled('Check the list')).onPressed, isNull);
    await addTest(tester, 'Blood sugar');
    expect(tester.widget<FilledButton>(filled('Check the list')).onPressed, isNull);
    await tester.enterText(find.widgetWithText(TextField, 'What do you want to know?'), '  ');
    await tester.pumpAndSettle();
    expect(tester.widget<FilledButton>(filled('Check the list')).onPressed, isNull);

    await addTest(tester, 'Blood sugar');
    expect(find.text('This test is already on the list.'), findsOneWidget);
    expect(find.byTooltip('Remove test 1'), findsOneWidget);
    await tester.tap(find.byTooltip('Remove test 1'));
    await tester.pumpAndSettle();
    expect(find.text('Blood sugar'), findsNothing);
    expect(find.text('This test is already on the list.'), findsNothing);

    await addTest(tester, 'Blood sugar');
    await addTest(tester, 'Blood sugar');
    expect(find.text('This test is already on the list.'), findsOneWidget);
    await tester.tap(find.text('Add another test'));
    await tester.pumpAndSettle();
    expect(find.text('This test is already on the list.', skipOffstage: false), findsNothing);
  });

  testWidgets('an answer lost on the way: the next try has the same key and orders nothing twice', (tester) async {
    final visit = VisitServer(session: sessionJson())..loseAnswer = true;
    final server = await pumpTests(tester, visit);
    await writeOne(tester);
    await checkList(tester);
    await confirm(tester);
    expect(find.byType(OrderTestsForm), findsOneWidget);
    expect(find.text('Tests ordered.'), findsNothing);
    await confirm(tester);
    final tries = sentTo(server);
    expect(tries, hasLength(2));
    expect(tries.last.headers['Idempotency-Key'], tries.first.headers['Idempotency-Key']);
    expect(tries.last.data, tries.first.data);
    expect(find.text('Tests ordered.'), findsOneWidget);
    expect(find.text('Blood sugar'), findsOneWidget);
  });

  testWidgets('Back right after the answer cannot skip the confirmation', (tester) async {
    final server = await pumpTests(tester, VisitServer(session: sessionJson()));
    await writeOne(tester);
    await checkList(tester);
    await tester.tap(find.descendant(of: find.byType(OrderTestsForm), matching: filled('Order tests')));
    await tester.pump(const Duration(milliseconds: 50));
    await tester.pump(const Duration(milliseconds: 50));
    expect(sentTo(server), hasLength(1));
    await tester.binding.handlePopRoute();
    await tester.pump(const Duration(milliseconds: 50));
    expect(filled('Check the list'), findsNothing, reason: 'the emptied first step never shows');
    await tester.pumpAndSettle();
    expect(find.byType(OrderTestsForm), findsNothing);
    expect(find.text('Tests ordered.'), findsOneWidget);
  });

  testWidgets('searches the tests the hospital offers, once per pause', (tester) async {
    final server = await pumpTests(tester, VisitServer(session: sessionJson()));
    await openForm(tester);
    await tester.tap(find.textContaining(RegExp('^Add (a|another) test\$')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'bl');
    await tester.pump(const Duration(milliseconds: 100));
    await tester.enterText(find.byType(TextField).last, 'blood');
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(server.requests.where((r) => r.path == testTypesPath), hasLength(2));
    expect(server.lastTo(testTypesPath).queryParameters['q'], 'blood');
  });

  testWidgets('a refusal and being offline keep the form, and every try sends the same key', (tester) async {
    final visit = VisitServer(session: sessionJson());
    final server = await pumpTests(tester, visit);
    await writeOne(tester);
    await checkList(tester);
    visit.refuse['POST $testsPath'] = const Failure(409, 'TEST_ORDER_DUPLICATE');
    await confirm(tester);
    expect(find.text('This test is already ordered for this visit and is not done yet.'), findsOneWidget);

    visit
      ..refuse.clear()
      ..offline = true;
    await confirm(tester);
    expect(find.textContaining('You are offline'), findsOneWidget);

    // Closed and opened again, it is the same list with the same key.
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    visit.offline = false;
    await openForm(tester);
    expect(find.text('Blood sugar'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Diabetes?'), findsOneWidget);
    await checkList(tester);
    await confirm(tester);
    final tries = sentTo(server);
    expect(tries, hasLength(3));
    expect({for (final r in tries) r.headers['Idempotency-Key']}, hasLength(1));
    expect(find.text('Tests ordered.'), findsOneWidget);

    await openForm(tester);
    expect(find.widgetWithText(TextField, 'Diabetes?'), findsNothing, reason: 'a saved list leaves the form empty');
  });

  testWidgets('already saved with other content: it says so, and the next form starts anew', (tester) async {
    final visit = VisitServer(session: sessionJson())
      ..refuse['POST $testsPath'] = const Failure(409, 'IDEMPOTENCY_CONFLICT');
    await pumpTests(tester, visit);
    await writeOne(tester);
    await checkList(tester);
    visit.tests = [testOrderJson(testName: 'Saved test')];
    await confirm(tester);
    expect(
      find.text('An earlier version of this was saved, this one was not. The latest is now shown.'),
      findsOneWidget,
    );
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.text('Saved test'), findsOneWidget);
    await openForm(tester);
    expect(find.byTooltip('Remove test 1'), findsNothing);
  });

  testWidgets('a visit that cannot have tests says why nothing was ordered', (tester) async {
    final visit = VisitServer(session: sessionJson())
      ..refuse['POST $testsPath'] = const Failure(409, 'SESSION_STATE_INVALID');
    await pumpTests(tester, visit);
    await writeOne(tester);
    await checkList(tester);
    await confirm(tester);
    expect(find.text('Tests can be ordered once the visit has started.'), findsOneWidget);
  });

  testWidgets('ordered tests show even when the list cannot be read again', (tester) async {
    final visit = VisitServer(session: sessionJson());
    await pumpTests(tester, visit);
    await writeOne(tester);
    await checkList(tester);
    visit.refuse['GET $testsPath'] = const Failure(500, 'INTERNAL_ERROR');
    await confirm(tester);
    expect(find.text('Tests ordered.'), findsOneWidget);
    expect(find.text('Blood sugar'), findsOneWidget);
    expect(find.text('No tests ordered yet'), findsNothing);
  });

  testWidgets('back leaves the last step first', (tester) async {
    await pumpTests(tester, VisitServer(session: sessionJson()));
    await writeOne(tester);
    await checkList(tester);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(OrderTestsForm), findsOneWidget);
    expect(filled('Check the list'), findsOneWidget);
  });
}
