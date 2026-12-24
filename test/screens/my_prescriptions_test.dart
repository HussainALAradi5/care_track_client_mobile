import 'package:care_track_client_mobile/config/routes/app_routes.dart';
import 'package:care_track_client_mobile/config/theme/app_theme.dart';
import 'package:care_track_client_mobile/constants/route_paths.dart';
import 'package:care_track_client_mobile/controllers/auth/auth_controller.dart';
import 'package:care_track_client_mobile/controllers/core/service_providers.dart';
import 'package:care_track_client_mobile/controllers/identity/care_mode_controller.dart';
import 'package:care_track_client_mobile/controllers/notifications/notification_opener.dart';
import 'package:care_track_client_mobile/controllers/ui/clock_controller.dart';
import 'package:care_track_client_mobile/enums/notifications/notification_link_type.dart';
import 'package:care_track_client_mobile/models/identity/session_user.dart';
import 'package:care_track_client_mobile/models/notifications/app_notification.dart';
import 'package:care_track_client_mobile/utilities/notifications/notification_route.dart';
import 'package:care_track_client_mobile/widgets/care/visit/detail_line.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../support/api_harness.dart';
import '../support/prescription_json.dart';
import '../support/visit_server.dart';
import 'notification_parity_test.dart' show Channel;

const _hospital = {'id': 'h1', 'code': 'H1', 'name': 'Dev Hospital', 'timeZone': 'Asia/Baghdad'};
const _minePath = '/patients/me/prescriptions';
const _waiting = 'Ready to collect at a pharmacy of the hospital. Bring your ID.';

/// The patient's side of the server. [prescriptions] may change while the app is open.
class PatientServer {
  PatientServer(this.prescriptions);

  List<Map<String, dynamic>> prescriptions;
  bool offline = false;

  Object? answer(RequestOptions r) {
    if (offline) throw DioException(requestOptions: r, type: DioExceptionType.connectionError);
    if (r.path == '$_minePath/rx1') {
      return prescriptions.isEmpty ? const Failure(404, 'PRESCRIPTION_NOT_FOUND') : prescriptions.first;
    }
    return switch (r.path) {
      _minePath => pageOf(prescriptions),
      '/patients/me/hospitals' => pageOf([_hospital]),
      '/notifications/unread-count' => {'unreadCount': 0},
      sessionPath => sessionJson(status: 'COMPLETED', summary: 'Rest'),
      _ => pageOf(const []),
    };
  }
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<(FakeServer, GoRouter)> pumpAt(
    WidgetTester tester,
    PatientServer server,
    String path, {
    SessionUser user = patient,
    ThemeData? theme,
  }) async {
    final router = GoRouter(initialLocation: path, routes: appRoutes());
    addTearDown(router.dispose);
    final fake = await pumpScreen(
      tester,
      MaterialApp.router(theme: theme ?? AppTheme.light(), routerConfig: router),
      server.answer,
      overrides: [
        authControllerProvider.overrideWith(() => FixedAuth(user)),
        // Signed in from the start: the app shows no screen before it knows who is.
        signedInUserIdProvider.overrideWithValue(user.userId),
        realtimeChannelProvider.overrideWithValue(Channel()),
        nowProvider.overrideWithValue(visitNow),
      ],
    );
    return (fake, router);
  }

  testWidgets('Overview leads to the list and one prescription, and the five tabs stay', (tester) async {
    final (server, _) = await pumpAt(tester, PatientServer([prescriptionJson()]), RoutePaths.home);
    await tester.tap(find.text('Prescriptions'));
    await tester.pumpAndSettle();
    expect(server.lastTo(_minePath).queryParameters, {'page': 0, 'pageSize': 20});
    expect(find.text('Waiting'), findsOneWidget);
    expect(find.byType(NavigationDestination), findsNWidgets(5));

    await tester.tap(find.text('Paracetamol 500 mg'));
    await tester.pumpAndSettle();
    expect(server.requests.last.path, '$_minePath/rx1');
    for (final text in [_waiting, 'Dana Doctor', '1 tablet · By mouth · Twice a day', 'For 5 days · Amount: 10']) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
    expect(find.widgetWithText(DetailLine, 'Dev Hospital'), findsOneWidget);
    expect(find.textContaining('Left:'), findsNothing);
    expect(find.byType(NavigationDestination), findsNWidgets(5));
  });

  testWidgets('a finished visit leads to the list', (tester) async {
    await pumpAt(tester, PatientServer([prescriptionJson()]), RoutePaths.visit('a1'));
    await tester.tap(find.text('Open prescriptions'));
    await tester.pumpAndSettle();
    expect(find.text('Paracetamol 500 mg'), findsOneWidget);
  });

  testWidgets('no prescriptions says so', (tester) async {
    await pumpAt(tester, PatientServer([]), RoutePaths.prescriptions);
    expect(find.text('No prescriptions yet'), findsOneWidget);
  });

  testWidgets('partly collected shows what was collected and is left of each medicine', (tester) async {
    final partly = prescriptionJson(
      status: 'PARTIALLY_COLLECTED',
      items: [
        prescriptionItemJson(collected: 10),
        prescriptionItemJson(id: 'i2', name: 'Syrup', quantity: 2.5, collected: 1.125),
      ],
    );
    await pumpAt(tester, PatientServer([partly]), RoutePaths.prescription('rx1'));
    expect(find.text('Partly collected'), findsOneWidget);
    expect(find.text('Collected: 10 · Left: 0'), findsOneWidget);
    expect(find.text('Collected: 1.125 · Left: 1.375'), findsOneWidget);
    expect(find.text(_waiting), findsNothing);
  });

  testWidgets('a semi-controlled medicine says what to bring, what to collect now and when the rest', (tester) async {
    final semi = prescriptionItemJson(
      name: 'Zopiclone',
      quantity: 60,
      collected: 30,
      control: 'SEMI_CONTROLLED',
      collectNow: 0,
      restOn: '2026-12-20',
    );
    final server = PatientServer([
      prescriptionJson(status: 'PARTIALLY_COLLECTED', items: [semi]),
    ]);
    await pumpAt(tester, server, RoutePaths.prescription('rx1'));
    expect(find.text('Semi-controlled'), findsOneWidget);
    expect(find.textContaining('the signed paper from your doctor'), findsOneWidget);
    expect(find.text('Nothing today · The rest from 20 Dec 2026'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    server.prescriptions = [
      prescriptionJson(status: 'CANCELLED', items: [semi]),
    ];
    await pumpAt(tester, server, RoutePaths.prescription('rx1'));
    expect(find.text('Cancelled by your doctor. Do not collect it.'), findsOneWidget);
    expect(find.textContaining('The rest from'), findsNothing);
  });

  testWidgets('collected and cancelled keep the medicines readable', (tester) async {
    final server = PatientServer([prescriptionJson(status: 'COLLECTED')]);
    await pumpAt(tester, server, RoutePaths.prescription('rx1'));
    expect(find.text('Collected'), findsOneWidget);
    expect(find.text('Paracetamol 500 mg'), findsOneWidget);
    expect(find.text(_waiting), findsNothing);

    await tester.pumpWidget(const SizedBox());
    server.prescriptions = [prescriptionJson(status: 'CANCELLED')];
    await pumpAt(tester, server, RoutePaths.prescription('rx1'));
    expect(find.text('Cancelled by your doctor. Do not collect it.'), findsOneWidget);
    expect(find.text('Paracetamol 500 mg'), findsOneWidget);
  });

  testWidgets('offline, what was loaded stays; one never loaded says so and offers to try again', (tester) async {
    final server = PatientServer([prescriptionJson()]);
    await pumpAt(tester, server, RoutePaths.prescription('rx1'));
    server.offline = true;
    await tester.fling(find.text(_waiting), const Offset(0, 1500), 3000);
    await tester.pumpAndSettle();
    expect(find.text(_waiting), findsOneWidget);
    expect(find.textContaining('You are offline'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await pumpAt(tester, server, RoutePaths.prescriptions);
    expect(find.textContaining('You are offline'), findsOneWidget);
    server.offline = false;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('Paracetamol 500 mg'), findsOneWidget);
  });

  testWidgets("another person's prescription shows an error, not an empty page", (tester) async {
    await pumpAt(tester, PatientServer([]), RoutePaths.prescription('rx1'));
    expect(find.text('Try again'), findsOneWidget);
  });

  test('prescription links open the prescription, on either side of the app', () {
    for (final staff in [true, false]) {
      final route = notificationRoute(NotificationLinkType.prescription, staff: staff, linkId: 'rx1');
      expect(route, '/prescriptions/rx1');
    }
    expect(notificationRoute(NotificationLinkType.prescription, staff: false), '/prescriptions');
  });

  AppNotification cancelledNews() => AppNotification(
    id: 'n1',
    type: 'PRESCRIPTION_CANCELLED',
    title: 'A prescription was cancelled',
    linkType: NotificationLinkType.prescription,
    linkId: 'rx1',
    hospitalId: 'h1',
    read: true,
    createdAt: visitNow,
  );

  testWidgets('the notification shows the latest of a prescription already open, with the list behind it', (
    tester,
  ) async {
    final server = PatientServer([prescriptionJson()]);
    final (_, router) = await pumpAt(tester, server, RoutePaths.prescription('rx1'));
    expect(find.text(_waiting), findsOneWidget);
    server.prescriptions = [prescriptionJson(status: 'CANCELLED')];
    final container = ProviderScope.containerOf(tester.element(find.text(_waiting)));
    router.go((await container.read(notificationOpenerProvider).open(cancelledNews()))!);
    await tester.pumpAndSettle();
    expect(find.text('Cancelled by your doctor. Do not collect it.'), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(router.state.matchedLocation, RoutePaths.prescriptions);
  });

  testWidgets('a staff member at work opens their own prescription on My care', (tester) async {
    await pumpAt(tester, PatientServer([prescriptionJson()]), RoutePaths.prescriptions, user: doctor);
    final container = ProviderScope.containerOf(tester.element(find.text('Paracetamol 500 mg')));
    expect(container.read(careModeProvider), isFalse);
    expect(await container.read(notificationOpenerProvider).open(cancelledNews()), '/prescriptions/rx1');
    expect(container.read(careModeProvider), isTrue);
    await tester.pumpAndSettle();
  });

  for (final (name, theme) in [('light', AppTheme.light), ('dark', AppTheme.dark)]) {
    testWidgets('list and details fit a small phone with large text, $name', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final server = PatientServer([prescriptionJson()]);
      final (_, router) = await pumpAt(tester, server, RoutePaths.prescriptions, theme: theme());
      tester.view.physicalSize = const Size(320, 568);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      router.go(RoutePaths.prescription('rx1'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}
