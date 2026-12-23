import 'package:care_track_client_mobile/config/routes/app_routes.dart';
import 'package:care_track_client_mobile/config/theme/app_theme.dart';
import 'package:care_track_client_mobile/constants/route_paths.dart';
import 'package:care_track_client_mobile/controllers/auth/auth_controller.dart';
import 'package:care_track_client_mobile/controllers/core/service_providers.dart';
import 'package:care_track_client_mobile/controllers/diagnostics/my_tests_controller.dart';
import 'package:care_track_client_mobile/controllers/identity/care_mode_controller.dart';
import 'package:care_track_client_mobile/controllers/notifications/notification_opener.dart';
import 'package:care_track_client_mobile/controllers/ui/clock_controller.dart';
import 'package:care_track_client_mobile/enums/notifications/notification_link_type.dart';
import 'package:care_track_client_mobile/models/identity/session_user.dart';
import 'package:care_track_client_mobile/models/notifications/app_notification.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../support/api_harness.dart';
import '../support/pictures.dart';
import '../support/test_order_json.dart';
import '../support/visit_server.dart';
import 'notification_parity_test.dart' show Channel;

const _hospital = {'id': 'h1', 'code': 'H1', 'name': 'Dev Hospital', 'timeZone': 'Asia/Baghdad'};
const _minePath = '/patients/me/test-orders';
const _waiting = 'Waiting for your doctor. You can read the result once they have reviewed it.';
const _correcting = 'This result is being corrected. Your doctor will look at it again.';

/// The patient's side of the server. [tests] may change while the app is open.
class PatientServer {
  PatientServer(this.tests);

  List<Map<String, dynamic>> tests;
  bool offline = false;

  Object? answer(RequestOptions r) {
    if (offline) throw DioException(requestOptions: r, type: DioExceptionType.connectionError);
    if (r.path == '$_minePath/to1') return tests.isEmpty ? const Failure(404, 'TEST_ORDER_NOT_FOUND') : tests.first;
    if (r.path == '$_minePath/to1/files/f1') return onePixel;
    if (r.path.contains('/files/')) return const Failure(404, 'MEDIA_NOT_FOUND');
    return switch (r.path) {
      _minePath => pageOf(tests),
      '/patients/me/hospitals' => pageOf([_hospital]),
      '/notifications/unread-count' => {'unreadCount': 0},
      _ => pageOf(const []),
    };
  }
}

Map<String, dynamic> _reviewed() => myTestJson(
  status: 'RESULTED',
  resultState: 'REVIEWED',
  results: [testResultJson(isUrgent: null, reviewed: true, reviewNote: 'Eat less sugar')],
);

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  setUpAll(setUpPictures);

  Future<(FakeServer, GoRouter)> pumpAt(
    WidgetTester tester,
    PatientServer server,
    String path, {
    SessionUser user = patient,
  }) async {
    final router = GoRouter(initialLocation: path, routes: appRoutes());
    addTearDown(router.dispose);
    final fake = await pumpScreen(
      tester,
      MaterialApp.router(theme: AppTheme.light(), routerConfig: router),
      server.answer,
      overrides: [
        authControllerProvider.overrideWith(() => FixedAuth(user)),
        signedInUserIdProvider.overrideWithValue(user.userId),
        realtimeChannelProvider.overrideWithValue(Channel()),
        nowProvider.overrideWithValue(visitNow),
      ],
    );
    return (fake, router);
  }

  testWidgets('Overview leads to the list with the preparation, and to one test', (tester) async {
    final (server, _) = await pumpAt(tester, PatientServer([myTestJson()]), RoutePaths.home);
    await tester.tap(find.text('My results'));
    await tester.pumpAndSettle();
    expect(server.lastTo(_minePath).queryParameters, {'page': 0, 'pageSize': 20});
    expect(find.text('To be done'), findsOneWidget);
    expect(find.text('Before the test: Do not eat for 8 hours'), findsOneWidget);
    expect(find.byType(NavigationDestination), findsNWidgets(5));

    await tester.tap(find.text('Blood sugar'));
    await tester.pumpAndSettle();
    expect(server.requests.last.path, '$_minePath/to1');
    expect(find.text('This test still has to be done. Bring your ID.'), findsOneWidget);
    expect(find.text('Do not eat for 8 hours'), findsOneWidget);
  });

  testWidgets('a reviewed result shows its values in words and the note', (tester) async {
    await pumpAt(tester, PatientServer([_reviewed()]), RoutePaths.result('to1'));
    for (final text in ['7.25 mmol/L', 'Above the range', "Doctor's note", 'Eat less sugar']) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
  });

  for (final (state, words) in [('WAITING_FOR_REVIEW', _waiting), ('CORRECTING', _correcting)]) {
    testWidgets('$state shows no values, even if the server sent some', (tester) async {
      final server = PatientServer([
        myTestJson(status: 'RESULTED', resultState: state, results: [testResultJson()]),
      ]);
      await pumpAt(tester, server, RoutePaths.result('to1'));
      expect(find.text(words), findsOneWidget);
      expect(find.text('7.25 mmol/L'), findsNothing);
      expect(find.text('Above the range'), findsNothing);
    });
  }

  testWidgets('the pictures of a reviewed result come from the patient route; without one the report stays', (
    tester,
  ) async {
    final server = PatientServer([
      myTestJson(
        status: 'RESULTED',
        resultState: 'REVIEWED',
        results: [
          testResultJson(
            isUrgent: null,
            reviewed: true,
            values: const [],
            findings: 'Clear',
            conclusion: 'No change',
            files: [testFileJson('f1'), testFileJson('lost')],
          ),
        ],
      ),
    ]);
    final (fake, _) = await pumpAt(tester, server, RoutePaths.result('to1'));
    await drawPictures(tester);
    expect(
      [
        for (final r in fake.requests)
          if (r.path.contains('/files/')) r.path,
      ],
      ['$_minePath/to1/files/f1', '$_minePath/to1/files/lost'],
    );
    expect(find.text('Clear'), findsOneWidget);
    expect(find.text('This file is not available.'), findsOneWidget);
  });

  testWidgets('stopped and cancelled tests say so', (tester) async {
    final server = PatientServer([myTestJson(status: 'STOPPED')]);
    await pumpAt(tester, server, RoutePaths.result('to1'));
    expect(find.text('This test could not be done. Ask your doctor what comes next.'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    server.tests = [myTestJson(status: 'CANCELLED')];
    await pumpAt(tester, server, RoutePaths.result('to1'));
    expect(find.text('Your doctor cancelled this test. You do not have to do it.'), findsOneWidget);
    expect(find.text('Before the test'), findsNothing);
  });

  testWidgets('an empty list says so; a failed one offers to try again and never looks empty', (tester) async {
    final server = PatientServer([]);
    await pumpAt(tester, server, RoutePaths.results);
    expect(find.text('No tests yet'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    server
      ..tests = [myTestJson()]
      ..offline = true;
    await pumpAt(tester, server, RoutePaths.results);
    expect(find.textContaining('You are offline'), findsOneWidget);
    expect(find.text('No tests yet'), findsNothing);
    server.offline = false;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('Blood sugar'), findsOneWidget);
  });

  testWidgets('a failed reload over an empty list does not say there are no tests', (tester) async {
    final server = PatientServer([]);
    await pumpAt(tester, server, RoutePaths.results);
    expect(find.text('Tests your doctor orders appear here.'), findsOneWidget);
    server.offline = true;
    ProviderScope.containerOf(tester.element(find.text('No tests yet'))).invalidate(myTestsProvider);
    await tester.pumpAndSettle();
    expect(find.text('No tests yet'), findsNothing);
    expect(find.textContaining('You are offline'), findsOneWidget);
  });

  testWidgets("another person's test shows an error, not an empty page", (tester) async {
    await pumpAt(tester, PatientServer([]), RoutePaths.result('to1'));
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('the notification shows the latest of a test already open, on My care for staff', (tester) async {
    final server = PatientServer([myTestJson(status: 'RESULTED', resultState: 'WAITING_FOR_REVIEW')]);
    final (_, router) = await pumpAt(tester, server, RoutePaths.result('to1'), user: doctor);
    server.tests = [_reviewed()];
    final container = ProviderScope.containerOf(tester.element(find.text(_waiting)));
    final path = await container
        .read(notificationOpenerProvider)
        .open(
          AppNotification(
            id: 'n1',
            type: 'TEST_RESULT_REVIEWED',
            title: 'A test result is ready',
            linkType: NotificationLinkType.testResult,
            linkId: 'to1',
            hospitalId: 'h1',
            read: true,
            createdAt: visitNow,
          ),
        );
    expect(path, '/results/to1');
    expect(container.read(careModeProvider), isTrue);
    router.go(path!);
    await tester.pumpAndSettle();
    expect(find.text('7.25 mmol/L'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(router.state.matchedLocation, RoutePaths.results);
  });

  testWidgets('list and result fit a small phone with large text', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final waiting = myTestJson(status: 'RESULTED', resultState: 'WAITING_FOR_REVIEW');
    final server = PatientServer([waiting]);
    final (_, router) = await pumpAt(tester, server, RoutePaths.results);
    tester.view.physicalSize = const Size(320, 568);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    server.tests = [_reviewed()];
    router.go(RoutePaths.result('to1'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
