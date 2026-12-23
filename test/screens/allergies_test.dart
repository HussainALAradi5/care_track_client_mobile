import 'dart:async';

import 'package:care_track_client_mobile/constants/app_constants.dart';
import 'package:care_track_client_mobile/controllers/auth/auth_controller.dart';
import 'package:care_track_client_mobile/controllers/care/patient_context_controller.dart';
import 'package:care_track_client_mobile/screens/patient/visit_screen.dart';
import 'package:care_track_client_mobile/widgets/care/visit/allergies/allergy_line.dart';
import 'package:care_track_client_mobile/widgets/care/visit/allergies/my_allergies.dart';
import 'package:care_track_client_mobile/widgets/common/feedback/shimmer_box.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import '../support/allergy_json.dart';
import '../support/api_harness.dart';
import '../support/visit_screens.dart';
import '../support/visit_server.dart';

Finder onLine(String text) => find.descendant(of: find.byType(AllergyLine), matching: find.text(text));

List<RequestOptions> postsTo(FakeServer server, String path) => [
  for (final r in server.requests)
    if (r.method == 'POST' && r.path == path) r,
];

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('the line under the header tells the three states apart', (tester) async {
    final active = [allergyJson(), allergyJson(id: 'al2', kind: 'WRITTEN', name: 'Latex')];
    final closed = allergyJson(id: 'al3', name: 'Aspirin', closeReason: 'Wrong');
    for (final (visit, words) in [
      (VisitServer()..allergies = [...active, closed], 'Allergies: Penicillins (Rash, severe) · Latex (Rash, severe)'),
      (VisitServer(), 'No known allergies'),
      (VisitServer()..asked = false, 'Nobody has asked about allergies'),
    ]) {
      await pumpVisit(tester, visit);
      expect(onLine(words), findsOneWidget);
      expect(find.descendant(of: find.byType(AllergyLine), matching: find.byType(Icon)), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
    }
  });

  testWidgets('a failed load, first or later, never reads as none', (tester) async {
    final visit = VisitServer()..refuse['GET $allergiesPath'] = const Failure(500, 'INTERNAL_ERROR');
    await pumpVisit(tester, visit);
    expect(onLine('Allergies could not be loaded'), findsOneWidget);
    expect(find.text('No known allergies'), findsNothing);
    expect(find.text('Nobody has asked about allergies'), findsNothing);
    expect(find.text('Add allergy'), findsNothing);

    visit.refuse.clear();
    await tester.tap(onLine('Try again'));
    await tester.pump();
    expect(find.descendant(of: find.byType(AllergyLine), matching: find.byType(ShimmerBox)), findsOneWidget);
    await tester.pumpAndSettle();
    expect(onLine('No known allergies'), findsOneWidget);

    visit.refuse['GET $allergiesPath'] = const Failure(500, 'INTERNAL_ERROR');
    await tester.fling(find.text('Rana Patient'), const Offset(0, 1500), 3000);
    await tester.pumpAndSettle();
    expect(onLine('Allergies could not be loaded'), findsOneWidget);
    expect(find.text('No known allergies'), findsNothing);
  });

  testWidgets('adds one from the list; after a lost answer the same content keeps its key', (tester) async {
    final visit = VisitServer()..loseAnswer = true;
    final server = await pumpVisit(tester, visit);
    await tapLast(tester, 'Add allergy');
    await tester.tap(find.text('Group of ingredients'));
    await tester.pumpAndSettle();
    await tapLast(tester, 'Choose a group');
    await tester.enterText(find.byType(TextField).last, 'pen');
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(server.lastTo(ingredientGroupsPath).queryParameters, {'page': 0, 'pageSize': 20, 'q': 'pen'});
    await tester.tap(find.widgetWithText(ListTile, 'Penicillins'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, 'Reaction (optional)'), ' Rash ');
    await tester.tap(find.text('Severe'));
    // Choosing the same kind again keeps what was picked.
    await tester.tap(find.text('Group of ingredients').first);
    await tester.pumpAndSettle();
    await tapLast(tester, 'Add allergy');
    expect(find.textContaining('You are offline'), findsOneWidget);
    expect(find.widgetWithText(TextField, ' Rash '), findsOneWidget);
    expect(onLine('Allergies: Penicillins (Rash, severe)'), findsOneWidget, reason: 'it was saved, so the list has it');

    await tapLast(tester, 'Add allergy');
    final tries = postsTo(server, allergiesPath);
    expect(tries, hasLength(2));
    expect(tries.first.headers['Idempotency-Key'], isNotNull);
    expect(tries.last.headers['Idempotency-Key'], tries.first.headers['Idempotency-Key']);
    expect(tries.last.data, {
      'ingredientId': null,
      'groupId': 'g1',
      'writtenName': null,
      'reaction': 'Rash',
      'severity': 'SEVERE',
    });
    expect(find.text('Allergy recorded.'), findsOneWidget);
    expect(onLine('Allergies: Penicillins (Rash, severe)'), findsOneWidget);
    expect(find.text('Rash · Severe'), findsOneWidget);
    expect(find.text('Confirm no known allergies'), findsNothing);
  });

  testWidgets('a written name says it cannot be compared; a refusal keeps it, and new content has a new key', (
    tester,
  ) async {
    final visit = VisitServer()..refuse['POST $allergiesPath'] = const Failure(409, 'ALLERGY_EXISTS');
    final server = await pumpVisit(tester, visit);
    await tapLast(tester, 'Add allergy');
    await tester.tap(find.text('Not a medicine'));
    await tester.pumpAndSettle();
    expect(find.textContaining("can't be compared with medicines"), findsOneWidget);
    await tester.enterText(find.widgetWithText(TextField, 'Name'), 'Latex');
    await tester.pumpAndSettle();
    await tapLast(tester, 'Add allergy');
    expect(find.text('This allergy is already recorded.'), findsOneWidget);

    visit.refuse.clear();
    await tester.enterText(find.widgetWithText(TextField, 'Latex'), 'Latex gloves');
    await tester.pumpAndSettle();
    await tapLast(tester, 'Add allergy');
    final tries = postsTo(server, allergiesPath);
    expect((tries.last.data as Map)['writtenName'], 'Latex gloves');
    expect(tries.last.headers['Idempotency-Key'], isNot(tries.first.headers['Idempotency-Key']));
    expect(onLine('Allergies: Latex gloves (severity unknown)'), findsOneWidget);
  });

  testWidgets('closing needs a reason; the allergy stays readable and somebody has to ask again', (tester) async {
    final server = await pumpVisit(tester, VisitServer()..allergies = [allergyJson()]);
    await tapLast(tester, 'Close allergy');
    expect(tester.widget<FilledButton>(filled('Close allergy')).onPressed, isNull);
    await tester.enterText(find.widgetWithText(TextField, 'Reason'), ' Recorded by mistake ');
    await tester.pumpAndSettle();
    await tapLast(tester, 'Close allergy');
    expect(server.lastTo(closeAllergyPath).data, {'reason': 'Recorded by mistake'});
    expect(onLine('Nobody has asked about allergies'), findsOneWidget);
    expect(find.text('Penicillins'), findsOneWidget);
    expect(find.text('Closed'), findsOneWidget);
    expect(find.text('Reason: Recorded by mistake'), findsOneWidget);
    expect(find.textContaining('Closed by Omar Next'), findsOneWidget);
    expect(find.text('Close allergy'), findsNothing);
  });

  testWidgets('confirming none is refused while an allergy was recorded meanwhile, and that one shows', (tester) async {
    final visit = VisitServer()..asked = false;
    final server = await pumpVisit(tester, visit);
    await tapLast(tester, 'Confirm no known allergies');
    visit
      ..allergies = [allergyJson()]
      ..refuse['POST $noneKnownPath'] = const Failure(409, 'ALLERGY_ACTIVE');
    await tapLast(tester, 'Confirm no known allergies');
    expect(find.text('This patient has an active allergy. The latest list is now shown.'), findsOneWidget);
    expect(onLine('Allergies: Penicillins (Rash, severe)'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    final again = await pumpVisit(tester, VisitServer()..asked = false);
    await tapLast(tester, 'Confirm no known allergies');
    await tapLast(tester, 'Confirm no known allergies');
    expect(postsTo(again, noneKnownPath).single.data, isNull);
    expect(postsTo(server, noneKnownPath), hasLength(1));
    expect(onLine('No known allergies'), findsOneWidget);
    expect(find.textContaining('Asked by Dana Doctor'), findsOneWidget);
  });

  group('the patient', () {
    Future<FakeServer> pumpMine(WidgetTester tester, Object mine) => pumpScreen(
      tester,
      const MyVisitScreen(appointmentId: 'a1'),
      (r) => switch (r.path) {
        '/patients/me/hospitals' => pageOf([
          {'id': 'h1', 'code': 'H1', 'name': 'Dev Hospital', 'timeZone': 'Asia/Baghdad'},
        ]),
        '/hospitals/h1/patients/u1/allergies' => mine,
        _ => VisitServer(
          session: sessionJson(status: 'COMPLETED', summary: 'Rest'),
        ).answer(r),
      },
      overrides: [authControllerProvider.overrideWith(() => FixedAuth(patient))],
    );

    testWidgets('reads their own allergies and changes nothing', (tester) async {
      await pumpMine(tester, allergyOverviewJson([allergyJson()]));
      expect(find.text('Penicillins'), findsOneWidget);
      expect(find.text('Rash · Severe'), findsOneWidget);
      for (final action in ['Add allergy', 'Close allergy', 'Confirm no known allergies', 'Open history']) {
        expect(find.text(action), findsNothing, reason: action);
      }
    });

    testWidgets('is told what to do when nobody has asked', (tester) async {
      await pumpMine(tester, allergyOverviewJson([], asked: false));
      expect(find.text('Tell your doctor or nurse about any allergy.'), findsOneWidget);
    });

    testWidgets("never sees another hospital's allergies while the chosen one loads", (tester) async {
      final other = Completer<Object?>();
      await pumpScreen(
        tester,
        const MyAllergies(),
        (r) => switch (r.path) {
          '/patients/me/hospitals' => pageOf([
            {'id': 'h1', 'code': 'H1', 'name': 'Dev Hospital', 'timeZone': 'Asia/Baghdad'},
            {'id': 'h2', 'code': 'H2', 'name': 'Other Hospital', 'timeZone': 'Asia/Baghdad'},
          ]),
          '/hospitals/h1/patients/u1/allergies' => allergyOverviewJson([allergyJson()]),
          _ => other.future,
        },
        overrides: [authControllerProvider.overrideWith(() => FixedAuth(patient))],
        preferences: {AppConstants.hospitalKey: 'h1'},
      );
      expect(find.text('Penicillins'), findsOneWidget);

      final container = ProviderScope.containerOf(tester.element(find.byType(MyAllergies)));
      await container.read(patientContextProvider.notifier).select('h2');
      await tester.pump();
      expect(find.text('Penicillins'), findsNothing);
      expect(find.byType(ShimmerBox), findsOneWidget);

      other.complete(allergyOverviewJson([]));
      await tester.pumpAndSettle();
      expect(find.text('No known allergies'), findsOneWidget);
    });

    testWidgets('sees a failed load as one', (tester) async {
      await pumpMine(tester, const Failure(500, 'INTERNAL_ERROR'));
      expect(find.text('Allergies could not be loaded'), findsOneWidget);
      expect(find.text('No known allergies'), findsNothing);
      expect(find.text('Rest'), findsOneWidget);
    });
  });
}
