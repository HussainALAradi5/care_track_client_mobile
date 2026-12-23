import 'package:care_track_client_mobile/config/theme/app_theme.dart';
import 'package:care_track_client_mobile/controllers/auth/auth_controller.dart';
import 'package:care_track_client_mobile/controllers/ui/clock_controller.dart';
import 'package:care_track_client_mobile/screens/patient/appointments_screen.dart';
import 'package:care_track_client_mobile/screens/patient/visit_screen.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../support/api_harness.dart';
import '../support/visit_server.dart';

const _hospital = {'id': 'h1', 'code': 'H1', 'name': 'Dev Hospital', 'timeZone': 'Asia/Baghdad'};

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<FakeServer> pump(WidgetTester tester, VisitServer visit, Widget screen) => pumpScreen(
    tester,
    screen,
    (RequestOptions r) => switch (r.path) {
      '/patients/me/hospitals' when !visit.offline => pageOf([_hospital]),
      '/hospitals/h1/patients/me/appointments' => pageOf([
        appointmentJson(status: 'COMPLETED'),
        {...appointmentJson(status: 'CHECKED_IN'), 'id': 'a2'},
      ]),
      _ => visit.answer(r),
    },
    overrides: [authControllerProvider.overrideWith(() => FixedAuth(patient)), nowProvider.overrideWithValue(visitNow)],
  );
  const screen = MyVisitScreen(appointmentId: 'a1');

  testWidgets('a finished visit shows who, where, the summary and the treatments', (tester) async {
    final visit = VisitServer(
      session: sessionJson(status: 'COMPLETED', summary: 'Rest for two days'),
    )..treatments.add(treatmentJson());
    await pump(tester, visit, screen);
    for (final text in [
      'Rest for two days',
      'Dana Doctor',
      'Dev Hospital',
      'Room 1',
      'Wound care',
      'Cleaned the wound',
    ]) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
    expect(find.text('Open documents'), findsOneWidget);
  });

  testWidgets('a finished visit without treatments says so', (tester) async {
    await pump(
      tester,
      VisitServer(
        session: sessionJson(status: 'COMPLETED', summary: 'Rest'),
      ),
      screen,
    );
    expect(find.text('No treatments were recorded'), findsOneWidget);
  });

  testWidgets('an open visit shows only that it is in progress', (tester) async {
    final server = await pump(tester, VisitServer(session: sessionJson()), screen);
    expect(find.text('Your visit is in progress. The summary appears here when it ends.'), findsOneWidget);
    expect(server.requests.where((r) => r.path == treatmentsPath), isEmpty);
  });

  testWidgets('a visit not started is no error; a failed load offers to try again', (tester) async {
    await pump(tester, VisitServer(), screen);
    expect(find.text('This visit has not started yet.'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    final visit = VisitServer(session: sessionJson())
      ..refuse['GET $sessionPath'] = const Failure(500, 'INTERNAL_ERROR');
    await pump(tester, visit, screen);
    visit.refuse.clear();
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Your visit is in progress'), findsOneWidget);
  });

  testWidgets('Visits opens a completed card, not one that has not started', (tester) async {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => const Scaffold(body: AppointmentsScreen()),
        ),
        GoRoute(path: '/visits/:id', builder: (_, state) => Text('opened ${state.pathParameters['id']}')),
      ],
    );
    addTearDown(router.dispose);
    await pump(tester, VisitServer(), MaterialApp.router(theme: AppTheme.light(), routerConfig: router));
    expect(find.text('See this visit'), findsOneWidget);
    await tester.tap(find.text('See this visit'));
    await tester.pumpAndSettle();
    expect(find.text('opened a1'), findsOneWidget);
  });
}
