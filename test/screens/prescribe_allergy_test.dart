import 'dart:async';

import 'package:care_track_client_mobile/config/theme/app_theme.dart';
import 'package:care_track_client_mobile/controllers/auth/auth_controller.dart';
import 'package:care_track_client_mobile/models/pharmacy/prescription.dart';
import 'package:care_track_client_mobile/widgets/care/visit/patient_history_page.dart';
import 'package:care_track_client_mobile/widgets/pharmacy/my_prescription_details.dart';
import 'package:care_track_client_mobile/widgets/pharmacy/prescribe/prescribe_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import '../support/allergy_json.dart';
import '../support/api_harness.dart';
import '../support/prescription_json.dart';
import '../support/visit_screens.dart';
import '../support/visit_server.dart';
import 'prescribe_test.dart' show chooseMedicine, confirm, finishedVisit, pumpFinished, sentTo, writeOne;

const _needed = 'Why is this medicine still needed?';
const _cannotCheck = "Allergies can't be checked now, so nothing can be prescribed.";
final _match = medicineAllergyJson(result: 'MATCH', allergies: [allergyJson()]);

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  bool canCheckList(WidgetTester tester) => tester.widget<FilledButton>(filled('Check the list')).onPressed != null;

  Future<void> checkList(WidgetTester tester) async {
    await tester.tap(filled('Check the list'));
    await tester.pumpAndSettle();
  }

  VisitServer allergicVisit() => finishedVisit()
    ..allergies = [allergyJson()]
    ..checks['med1'] = _match;

  testWidgets('a match waits for a reason, which the confirm step repeats and the server gets', (tester) async {
    final server = await pumpFinished(tester, allergicVisit());
    await writeOne(tester);
    expect(server.lastTo(allergyCheckPath).data, {
      'medicineIds': ['med1'],
    });
    expect(find.text('Allergy: Penicillins (Rash, severe)'), findsOneWidget);
    expect(find.text('The pharmacist sees this too.'), findsOneWidget);
    expect(find.byIcon(Icons.warning_rounded), findsNWidgets(2), reason: 'on the allergies and on the medicine');
    expect(canCheckList(tester), isFalse);
    await tester.enterText(find.widgetWithText(TextField, _needed), '   ');
    await tester.pumpAndSettle();
    expect(canCheckList(tester), isFalse);

    await tester.enterText(find.widgetWithText(TextField, _needed), ' Nothing else works ');
    await tester.pumpAndSettle();
    await checkList(tester);
    expect(find.text('Allergy: Penicillins (Rash, severe)'), findsOneWidget);
    expect(find.text('Prescribed despite an allergy: Nothing else works'), findsOneWidget);
    await confirm(tester);
    final item = ((sentTo(server).single.data as Map)['items'] as List).single as Map;
    expect(item['allergyReason'], 'Nothing else works');
    expect(item['allergyIds'], ['al1']);
    expect(find.byType(PrescribeForm), findsNothing);
    expect(find.text('Prescribed despite an allergy: Nothing else works'), findsOneWidget, reason: 'on the visit too');
  });

  testWidgets('a related match is worded as one and needs a reason; another medicine starts without it', (
    tester,
  ) async {
    final ampicillin = allergyJson(kind: 'INGREDIENT', name: 'Ampicillin', reaction: null, severity: 'UNKNOWN');
    final visit = finishedVisit()
      ..allergies = [ampicillin]
      ..checks['med1'] = medicineAllergyJson(result: 'RELATED', allergies: [ampicillin])
      ..checks['med2'] = medicineAllergyJson(medicineId: 'med2', result: 'RELATED', allergies: [ampicillin]);
    await pumpFinished(tester, visit);
    await writeOne(tester);
    expect(find.text('Related to an allergy: Ampicillin (severity unknown)'), findsOneWidget);
    expect(canCheckList(tester), isFalse);
    await tester.enterText(find.widgetWithText(TextField, _needed), 'Needed');
    await tester.pumpAndSettle();
    expect(canCheckList(tester), isTrue);

    await tester.tap(find.text('Paracetamol 500 mg'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ListTile, 'Ibuprofen 400 mg'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextField, 'Needed'), findsNothing);
    expect(canCheckList(tester), isFalse);
  });

  testWidgets('not checked says why and can be prescribed; no match never reads as safe', (tester) async {
    final visit = finishedVisit()..checks['med1'] = medicineAllergyJson(result: 'NOT_CHECKED');
    await pumpFinished(tester, visit);
    await writeOne(tester);
    expect(find.text('Not checked: this medicine has no ingredients yet'), findsOneWidget);
    expect(canCheckList(tester), isTrue);

    await tester.pumpWidget(const SizedBox());
    visit.asked = false;
    await pumpFinished(tester, visit);
    await writeOne(tester);
    expect(find.text('Not checked: nobody has asked this patient about allergies'), findsOneWidget);
    expect(canCheckList(tester), isTrue);

    await tester.pumpWidget(const SizedBox());
    await pumpFinished(tester, finishedVisit());
    await writeOne(tester);
    expect(find.text('Matches no recorded allergy'), findsOneWidget);
    expect(find.textContaining(RegExp('safe', caseSensitive: false)), findsNothing);
  });

  testWidgets('offline or failed, the form cannot check and does not issue until it can', (tester) async {
    final visit = finishedVisit();
    final server = await pumpFinished(tester, visit);
    visit.refuse['POST $allergyCheckPath'] = const Failure(500, 'INTERNAL_ERROR');
    await writeOne(tester);
    expect(find.text('This medicine could not be checked'), findsOneWidget);
    expect(find.text(_cannotCheck), findsOneWidget);
    expect(canCheckList(tester), isFalse);

    visit
      ..refuse.clear()
      ..offline = true;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('Allergies could not be loaded'), findsOneWidget);
    expect(find.text('No known allergies'), findsNothing);
    expect(find.text(_cannotCheck), findsOneWidget);
    expect(canCheckList(tester), isFalse);
    expect(sentTo(server), isEmpty);

    visit.offline = false;
    await tester.tap(find.text('Try again').last);
    await tester.pumpAndSettle();
    expect(find.text(_cannotCheck), findsNothing);
    expect(find.widgetWithText(TextField, '1 tablet'), findsOneWidget);
    expect(canCheckList(tester), isTrue);
  });

  testWidgets('an allergy recorded meanwhile keeps everything typed and asks for its reason', (tester) async {
    final visit = finishedVisit();
    final server = await pumpFinished(tester, visit);
    await writeOne(tester);
    await checkList(tester);
    visit
      ..allergies = [allergyJson()]
      ..checks['med1'] = _match
      ..refuse['POST $prescriptionsPath'] = const Failure(409, 'PRESCRIPTION_ALLERGY');
    await confirm(tester);
    expect(
      find.text('Not saved: a medicine matches an allergy. Write why it is still needed, or change it.'),
      findsOneWidget,
    );
    expect(find.text('Allergies: Penicillins (Rash, severe)'), findsOneWidget);
    expect(find.text('Allergy: Penicillins (Rash, severe)'), findsOneWidget);
    for (final typed in ['1 tablet', 'By mouth', 'Twice a day', '5', '10']) {
      expect(find.widgetWithText(TextField, typed), findsOneWidget, reason: typed);
    }
    expect(canCheckList(tester), isFalse);

    visit.refuse.clear();
    await tester.enterText(find.widgetWithText(TextField, _needed), 'Needed');
    await tester.pumpAndSettle();
    await checkList(tester);
    await confirm(tester);
    expect(sentTo(server), hasLength(2));
    expect(find.byType(PrescribeForm), findsNothing);
  });

  testWidgets('a reason does not cover an allergy recorded after it was written', (tester) async {
    final visit = allergicVisit();
    final server = await pumpFinished(tester, visit);
    await writeOne(tester);
    await tester.enterText(find.widgetWithText(TextField, _needed), 'Needed');
    await tester.pumpAndSettle();
    await checkList(tester);
    final added = allergyJson(id: 'al2', kind: 'INGREDIENT', name: 'Amoxicillin');
    visit
      ..allergies = [allergyJson(), added]
      ..checks['med1'] = medicineAllergyJson(result: 'MATCH', allergies: [allergyJson(), added])
      ..refuse['POST $prescriptionsPath'] = const Failure(409, 'PRESCRIPTION_ALLERGY');
    await confirm(tester);
    const outdated = 'You wrote this before another allergy was recorded. Read the allergies again.';
    expect(find.text(outdated), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Needed'), findsOneWidget);
    expect(canCheckList(tester), isFalse);

    visit.refuse.clear();
    await tapLast(tester, 'Reason still applies');
    expect(find.text(outdated), findsNothing);
    await checkList(tester);
    await confirm(tester);
    final item = ((sentTo(server).last.data as Map)['items'] as List).single as Map;
    expect(item['allergyIds'], ['al1', 'al2']);
  });

  testWidgets('reads the allergies again when the form opens', (tester) async {
    final visit = finishedVisit();
    await pumpFinished(tester, visit);
    expect(find.text('No known allergies'), findsWidgets);
    visit.allergies = [allergyJson(kind: 'WRITTEN', name: 'Latex', reaction: null, severity: 'MILD')];
    await writeOne(tester);
    expect(find.text('Allergies: Latex (mild)'), findsOneWidget);
    expect(find.text('No match found, but not compared: Latex'), findsOneWidget);
  });

  testWidgets('says nothing harmless about a medicine while the allergies are unknown', (tester) async {
    final visit = finishedVisit();
    await pumpFinished(tester, visit);
    visit.refuse['GET $allergiesPath'] = const Failure(500, 'INTERNAL_ERROR');
    await writeOne(tester);
    expect(find.text('This medicine could not be checked'), findsOneWidget);
    expect(find.text('Matches no recorded allergy'), findsNothing);
    expect(canCheckList(tester), isFalse);
  });

  testWidgets('no match names the written allergies that cannot be compared', (tester) async {
    await pumpFinished(tester, finishedVisit()..allergies = [allergyJson(kind: 'WRITTEN', name: 'Latex')]);
    await writeOne(tester);
    expect(find.text('No match found, but not compared: Latex'), findsOneWidget);
  });

  testWidgets('a reason whose match is gone is not sent', (tester) async {
    final visit = allergicVisit();
    final server = await pumpFinished(tester, visit);
    await writeOne(tester);
    await tester.enterText(find.widgetWithText(TextField, _needed), 'Needed');
    await tester.pumpAndSettle();
    visit.checks.clear();
    await tapLast(tester, 'Open history');
    await tapLast(tester, 'Close allergy');
    await tester.enterText(find.widgetWithText(TextField, 'Reason'), 'Wrong');
    await tester.pumpAndSettle();
    await tapLast(tester, 'Close allergy');
    await tester.pageBack();
    // Until the snack that covers the button is gone.
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(find.text('Matches no recorded allergy'), findsOneWidget);
    await checkList(tester);
    await confirm(tester);
    final item = ((sentTo(server).single.data as Map)['items'] as List).single as Map;
    expect(item.containsKey('allergyReason'), isFalse);
  });

  testWidgets('a late answer for a medicine that was changed shows nowhere', (tester) async {
    final visit = allergicVisit();
    final release = Completer<void>();
    await pumpScreen(
      tester,
      const PrescribeForm(appointmentId: 'a1', patientId: 'p1'),
      (r) => r.path == allergyCheckPath && '${r.data}'.contains('med1')
          ? release.future.then((_) => visit.answer(r))
          : visit.answer(r),
      permissions: prescriberPermissions,
      overrides: [authControllerProvider.overrideWith(() => FixedAuth(doctor))],
    );
    // The skeleton never settles while the first answer is held back.
    Future<void> tapAndWait(Finder target) async {
      await tester.tap(target);
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    await tapAndWait(find.text('Choose a medicine'));
    await tapAndWait(find.widgetWithText(ListTile, 'Paracetamol 500 mg'));
    expect(find.text('Allergies are being checked. You can prescribe after that.'), findsOneWidget);
    expect(canCheckList(tester), isFalse);
    await tapAndWait(find.text('Paracetamol 500 mg'));
    await tapAndWait(find.widgetWithText(ListTile, 'Ibuprofen 400 mg'));
    expect(find.text('Matches no recorded allergy'), findsOneWidget);

    release.complete();
    await tester.pumpAndSettle();
    expect(find.text('Matches no recorded allergy'), findsOneWidget);
    expect(find.text('Allergy: Penicillins (Rash, severe)'), findsNothing);
    expect(find.widgetWithText(TextField, _needed), findsNothing);
  });

  testWidgets('the issued reason shows to staff, never to the patient', (tester) async {
    final issued = prescriptionJson(items: [prescriptionItemJson(allergyReason: 'Nothing else works')]);
    await pumpFinished(tester, finishedVisit()..prescriptions = [issued]);
    expect(find.text('Prescribed despite an allergy: Nothing else works'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    final details = MyPrescriptionDetails(prescription: Prescription.fromJson(issued));
    await pumpScreen(tester, SingleChildScrollView(child: details), (_) => null);
    expect(find.text('1 tablet · By mouth · Twice a day'), findsOneWidget);
    expect(find.textContaining('Nothing else works'), findsNothing);
  });

  for (final (name, theme) in [('light', AppTheme.light), ('dark', AppTheme.dark)]) {
    testWidgets('a match and the history fit a small phone with large text, $name', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final visit = allergicVisit()..allergies = [allergyJson(), allergyJson(id: 'al2', closeReason: 'Wrong')];
      for (final screen in [
        const PrescribeForm(appointmentId: 'a1', patientId: 'p1'),
        const PatientHistoryPage(patientId: 'p1'),
      ]) {
        await pumpScreen(
          tester,
          Theme(data: theme(), child: screen),
          visit.answer,
          permissions: prescriberPermissions,
          overrides: [authControllerProvider.overrideWith(() => FixedAuth(doctor))],
        );
        if (screen is PrescribeForm) {
          await chooseMedicine(tester, 'Paracetamol 500 mg');
          expect(find.text('Allergy: Penicillins (Rash, severe)'), findsOneWidget);
        }
        tester.view.physicalSize = const Size(320, 568);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
      }
    });
  }
}
