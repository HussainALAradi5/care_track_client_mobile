import 'package:care_track_client_mobile/config/theme/app_theme.dart';
import 'package:care_track_client_mobile/controllers/auth/auth_controller.dart';
import 'package:care_track_client_mobile/enums/identity/user_type.dart';
import 'package:care_track_client_mobile/models/identity/session_user.dart';
import 'package:care_track_client_mobile/widgets/pharmacy/prescribe/prescribe_form.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import '../support/api_harness.dart';
import '../support/prescription_json.dart';
import '../support/visit_screens.dart';
import '../support/visit_server.dart';

VisitServer finishedVisit({int version = 1}) => VisitServer(
  session: sessionJson(status: 'COMPLETED', version: version, summary: 'Rest'),
);

Future<FakeServer> pumpFinished(WidgetTester tester, VisitServer visit, {SessionUser user = doctor}) =>
    pumpVisit(tester, visit, user: user, permissions: prescriberPermissions);

Future<void> openForm(WidgetTester tester) async {
  await tester.tap(filled('Prescribe').first);
  await tester.pumpAndSettle();
}

Future<void> chooseMedicine(WidgetTester tester, String label) async {
  await tester.tap(find.text('Choose a medicine').first);
  await tester.pumpAndSettle();
  await tester.tap(find.widgetWithText(ListTile, label));
  await tester.pumpAndSettle();
}

/// Types into the last card.
Future<void> typeInstructions(WidgetTester tester, {String days = '5', String amount = '10'}) async {
  for (final (label, text) in [
    ('Dose', '1 tablet'),
    ('How to take it', 'By mouth'),
    ('How often', 'Twice a day'),
    ('Days', days),
    ('Amount', amount),
  ]) {
    await tester.enterText(find.widgetWithText(TextField, label).last, text);
  }
  await tester.pumpAndSettle();
}

Future<void> writeOne(WidgetTester tester) async {
  await openForm(tester);
  await chooseMedicine(tester, 'Paracetamol 500 mg');
  await typeInstructions(tester);
}

/// The confirm step's own button.
Future<void> confirm(WidgetTester tester) async {
  await tester.tap(find.descendant(of: find.byType(PrescribeForm), matching: filled('Prescribe')));
  await tester.pumpAndSettle();
}

List<RequestOptions> sentTo(FakeServer server) => [
  for (final r in server.requests)
    if (r.method == 'POST' && r.path == prescriptionsPath) r,
];

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('prescribes from the active medicines, after checking the whole list', (tester) async {
    final server = await pumpFinished(tester, finishedVisit());
    expect(find.text('Nothing prescribed yet'), findsOneWidget);
    await openForm(tester);
    expect(find.text('No known allergies'), findsOneWidget);
    expect(tester.widget<FilledButton>(filled('Check the list')).onPressed, isNull);

    await tester.tap(find.text('Choose a medicine'));
    await tester.pumpAndSettle();
    expect(server.lastTo(medicinesPath).queryParameters, {'page': 0, 'pageSize': 20, 'status': 'ACTIVE'});
    final before = server.requests.where((r) => r.path == medicinesPath).length;
    await tester.enterText(find.byType(TextField).last, 'pa');
    await tester.pump(const Duration(milliseconds: 100));
    await tester.enterText(find.byType(TextField).last, 'para');
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(server.requests.where((r) => r.path == medicinesPath).length, before + 1, reason: 'one search per pause');
    expect(server.lastTo(medicinesPath).queryParameters['q'], 'para');
    await tester.tap(find.widgetWithText(ListTile, 'Paracetamol 500 mg'));
    await tester.pumpAndSettle();
    await typeInstructions(tester, amount: '2.125');

    await tester.tap(filled('Check the list'));
    await tester.pumpAndSettle();
    expect(sentTo(server), isEmpty, reason: 'nothing is sent before the list is confirmed');
    expect(find.text('Paracetamol 500 mg'), findsOneWidget);
    expect(find.text('1 tablet · By mouth · Twice a day'), findsOneWidget);
    expect(find.text('For 5 days · Amount: 2.125'), findsOneWidget);

    await confirm(tester);
    final sent = sentTo(server).single;
    expect(sent.headers['Idempotency-Key'], isNotNull);
    expect(sent.data, {
      'expectedSessionVersion': 1,
      'items': [
        {
          'medicineId': 'med1',
          'dose': '1 tablet',
          'route': 'By mouth',
          'frequency': 'Twice a day',
          'durationDays': 5,
          'quantity': 2.125,
        },
      ],
    });
    expect(find.byType(PrescribeForm), findsNothing);
    expect(find.text('Prescription saved. The patient was notified.'), findsOneWidget);
    expect(find.text('Waiting'), findsOneWidget);
    expect(find.text('Nothing prescribed yet'), findsNothing);
  });

  testWidgets('a controlled medicine is refused, a semi-controlled one says what it needs', (tester) async {
    final visit = finishedVisit()
      ..medicines = [
        medicineJson(name: 'Morphine', strength: '10 mg', control: 'CONTROLLED'),
        medicineJson(id: 'med2', name: 'Zopiclone', strength: '7.5 mg', control: 'SEMI_CONTROLLED'),
      ];
    final server = await pumpFinished(tester, visit);
    await openForm(tester);
    await chooseMedicine(tester, 'Morphine 10 mg');
    await typeInstructions(tester);
    expect(find.text("Prescribe this medicine on the Ministry of Health's own form."), findsOneWidget);
    expect(tester.widget<FilledButton>(filled('Check the list')).onPressed, isNull);

    await tester.tap(find.text('Morphine 10 mg'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ListTile, 'Zopiclone 7.5 mg'));
    await tester.pumpAndSettle();
    expect(find.textContaining('at most one month at a time'), findsOneWidget);
    await tester.tap(filled('Check the list'));
    await tester.pumpAndSettle();
    expect(find.text('Semi-controlled'), findsOneWidget);

    visit.refuse['POST $prescriptionsPath'] = const Failure(409, 'BIRTH_DATE_REQUIRED');
    await confirm(tester);
    expect(find.textContaining('needs the date of birth'), findsOneWidget);
    visit.refuse.clear();
    await confirm(tester);
    expect(sentTo(server), hasLength(2));
    expect(find.byType(PrescribeForm), findsNothing);
    expect(find.textContaining('Print the page to sign from the CareTrack website.'), findsOneWidget);
  });

  testWidgets('the same medicine cannot be added twice', (tester) async {
    await pumpFinished(tester, finishedVisit());
    await writeOne(tester);
    await tester.tap(find.text('Add medicine'));
    await tester.pumpAndSettle();
    await chooseMedicine(tester, 'Paracetamol 500 mg');
    expect(find.text('This medicine is already on the prescription.'), findsOneWidget);
    expect(find.text('Choose a medicine'), findsOneWidget);

    await chooseMedicine(tester, 'Ibuprofen 400 mg');
    expect(find.text('This medicine is already on the prescription.'), findsNothing);
    await typeInstructions(tester);
    expect(tester.widget<FilledButton>(filled('Check the list')).onPressed, isNotNull);

    await tester.tap(find.byTooltip('Remove this medicine').last);
    await tester.pumpAndSettle();
    expect(find.text('Ibuprofen 400 mg'), findsNothing);
    expect(find.byTooltip('Remove this medicine'), findsNothing, reason: 'one medicine always stays');
  });

  testWidgets('days and amount outside the rules hold the form back', (tester) async {
    await pumpFinished(tester, finishedVisit());
    await openForm(tester);
    await chooseMedicine(tester, 'Paracetamol 500 mg');
    for (final (days, amount) in [('366', '10'), ('0', '10'), ('5', '0'), ('5', '1.2345')]) {
      await typeInstructions(tester, days: days, amount: amount);
      expect(tester.widget<FilledButton>(filled('Check the list')).onPressed, isNull, reason: '$days, $amount');
    }
    await typeInstructions(tester, days: '365', amount: '0.001');
    expect(tester.widget<FilledButton>(filled('Check the list')).onPressed, isNotNull);
  });

  testWidgets('a refusal and being offline keep the form, and every try sends the same key', (tester) async {
    final visit = finishedVisit();
    final server = await pumpFinished(tester, visit);
    await writeOne(tester);
    await tester.tap(filled('Check the list'));
    await tester.pumpAndSettle();

    visit
      ..session = sessionJson(status: 'COMPLETED', version: 7, summary: 'Rest')
      ..refuse['POST $prescriptionsPath'] = const Failure(409, 'VERSION_CONFLICT');
    await confirm(tester);
    expect(find.text('This changed meanwhile. The latest version is now shown.'), findsOneWidget);

    visit
      ..refuse.clear()
      ..offline = true;
    await confirm(tester);
    expect(find.textContaining('You are offline'), findsOneWidget);

    // Closed and opened again, it is the same prescription with the same key.
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.byType(PrescribeForm), findsNothing);
    visit.offline = false;
    await openForm(tester);
    expect(find.text('Paracetamol 500 mg'), findsOneWidget);
    expect(find.widgetWithText(TextField, '1 tablet'), findsOneWidget);
    await tester.tap(filled('Check the list'));
    await tester.pumpAndSettle();
    await confirm(tester);

    final tries = sentTo(server);
    expect(tries, hasLength(3));
    expect({for (final r in tries) r.headers['Idempotency-Key']}, hasLength(1));
    expect((tries.last.data as Map)['expectedSessionVersion'], 7);
    expect(find.text('Prescription saved. The patient was notified.'), findsOneWidget);

    await openForm(tester);
    expect(find.text('Choose a medicine'), findsOneWidget, reason: 'a saved prescription leaves the form empty');
  });

  testWidgets('one already saved with other content says so, and the next form starts anew', (tester) async {
    final visit = finishedVisit()..refuse['POST $prescriptionsPath'] = const Failure(409, 'IDEMPOTENCY_CONFLICT');
    await pumpFinished(tester, visit);
    await writeOne(tester);
    await tester.tap(filled('Check the list'));
    await tester.pumpAndSettle();
    visit.prescriptions = [prescriptionJson()];
    await confirm(tester);
    expect(find.text('This was already saved. Check the list.'), findsOneWidget);
    await tester.tap(find.text('Change the list'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextField, '1 tablet'), findsOneWidget);
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.text('Waiting'), findsOneWidget, reason: 'the saved one is on the list');
    await openForm(tester);
    expect(find.text('Choose a medicine'), findsOneWidget);
  });

  testWidgets('back leaves the last step first', (tester) async {
    await pumpFinished(tester, finishedVisit());
    await writeOne(tester);
    await tester.tap(filled('Check the list'));
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(PrescribeForm), findsOneWidget);
    expect(filled('Check the list'), findsOneWidget);
  });

  testWidgets('the allergies open the history over the form', (tester) async {
    await pumpFinished(tester, finishedVisit());
    await openForm(tester);
    await tester.tap(find.text('Open history'));
    await tester.pumpAndSettle();
    expect(find.text('Asthma'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(PrescribeForm), findsOneWidget);
  });

  testWidgets('before the visit is finished nobody prescribes', (tester) async {
    final server = await pumpFinished(tester, VisitServer(session: sessionJson()));
    expect(find.text('You can prescribe once the visit is finished.'), findsOneWidget);
    expect(find.text('Prescribe'), findsNothing);
    expect(server.requests.where((r) => r.path == prescriptionsPath), isEmpty);
  });

  testWidgets('the rest of the care team reads the prescriptions without Prescribe or Cancel', (tester) async {
    const colleague = SessionUser(userId: 'u9', name: 'Omar Next', userType: UserType.doctor, username: 'omar');
    await pumpFinished(tester, finishedVisit()..prescriptions = [prescriptionJson()], user: colleague);
    expect(find.text('Paracetamol 500 mg'), findsOneWidget);
    expect(find.text('Prescribe'), findsNothing);
    expect(find.text('Cancel prescription'), findsNothing);
  });

  testWidgets('the prescriber cancels with a reason; a refusal keeps it', (tester) async {
    final visit = finishedVisit()
      ..prescriptions = [prescriptionJson()]
      ..refuse['POST $cancelPrescriptionPath'] = const Failure(409, 'PICKUP_ALREADY_ATTENDED');
    final server = await pumpFinished(tester, visit);
    await tester.tap(find.text('Cancel prescription'));
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(find.byType(TextField)).maxLength, 500);
    await tester.enterText(find.byType(TextField), ' Wrong dose ');
    await tester.pumpAndSettle();
    await tapLast(tester, 'Cancel prescription');
    expect(find.text('This patient is being served at a pharmacy now.'), findsOneWidget);
    expect(find.widgetWithText(TextField, ' Wrong dose '), findsOneWidget);

    visit.refuse.clear();
    await tapLast(tester, 'Cancel prescription');
    expect(server.lastTo(cancelPrescriptionPath).data, {'reason': 'Wrong dose'});
    expect(find.text('Prescription cancelled.'), findsOneWidget);
    expect(find.text('Cancelled'), findsOneWidget);
    expect(find.text('Reason: Wrong dose'), findsOneWidget);
    expect(find.text('Cancel prescription'), findsNothing);
  });

  testWidgets('a prescription partly given can no longer be cancelled', (tester) async {
    final given = prescriptionJson(status: 'PARTIALLY_COLLECTED', items: [prescriptionItemJson(collected: 4)]);
    await pumpFinished(tester, finishedVisit()..prescriptions = [given]);
    expect(find.text('Partly collected'), findsOneWidget);
    expect(find.text('Collected: 4 · Left: 6'), findsOneWidget);
    expect(find.text('Cancel prescription'), findsNothing);
  });

  for (final (name, theme) in [('light', AppTheme.light), ('dark', AppTheme.dark)]) {
    testWidgets('the form fits a small phone with large text, $name', (tester) async {
      await pumpScreen(
        tester,
        Theme(
          data: theme(),
          child: const MediaQuery(
            data: MediaQueryData(size: Size(320, 568), textScaler: TextScaler.linear(1.5)),
            child: PrescribeForm(appointmentId: 'a1', patientId: 'p1'),
          ),
        ),
        finishedVisit().answer,
        permissions: prescriberPermissions,
        overrides: [authControllerProvider.overrideWith(() => FixedAuth(doctor))],
      );
      tester.view.physicalSize = const Size(320, 568);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.drag(find.byType(ListView), const Offset(0, -900));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}
