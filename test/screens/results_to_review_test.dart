import 'package:care_track_client_mobile/config/routes/app_routes.dart';
import 'package:care_track_client_mobile/config/theme/app_theme.dart';
import 'package:care_track_client_mobile/constants/route_paths.dart';
import 'package:care_track_client_mobile/controllers/auth/auth_controller.dart';
import 'package:care_track_client_mobile/controllers/core/service_providers.dart';
import 'package:care_track_client_mobile/controllers/identity/care_mode_controller.dart';
import 'package:care_track_client_mobile/controllers/identity/staff_context_controller.dart';
import 'package:care_track_client_mobile/controllers/notifications/notification_opener.dart';
import 'package:care_track_client_mobile/controllers/ui/clock_controller.dart';
import 'package:care_track_client_mobile/enums/notifications/notification_link_type.dart';
import 'package:care_track_client_mobile/models/notifications/app_notification.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../support/api_harness.dart';
import '../support/test_order_json.dart';
import '../support/visit_screens.dart';
import '../support/visit_server.dart';
import 'notification_parity_test.dart' show Channel;

VisitServer withTests(List<Map<String, dynamic>> tests) => VisitServer(session: sessionJson())..tests = tests;

AppNotification _news(String type) => AppNotification(
  id: 'n1',
  type: type,
  title: 'A test result is ready to review',
  linkType: NotificationLinkType.testOrder,
  linkId: 'to1',
  hospitalId: 'h1',
  read: true,
  createdAt: visitNow,
);

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<(FakeServer, GoRouter)> pumpAt(
    WidgetTester tester,
    VisitServer visit,
    String path, {
    Set<String> permissions = testDoctorPermissions,
    Set<String> alsoWorksAt = const {},
  }) async {
    final router = GoRouter(initialLocation: path, routes: appRoutes());
    addTearDown(router.dispose);
    final server = await pumpScreen(
      tester,
      MaterialApp.router(theme: AppTheme.light(), routerConfig: router),
      (r) => r.path == '/notifications/unread-count' ? {'unreadCount': 0} : visit.answer(r),
      permissions: permissions,
      alsoWorksAt: alsoWorksAt,
      overrides: [
        authControllerProvider.overrideWith(() => FixedAuth(doctor)),
        signedInUserIdProvider.overrideWithValue(doctor.userId),
        realtimeChannelProvider.overrideWithValue(Channel()),
        nowProvider.overrideWithValue(visitNow),
      ],
    );
    return (server, router);
  }

  testWidgets('the Results tab lists what waits; one opens, is reviewed and leaves the list', (tester) async {
    final (server, router) = await pumpAt(tester, withTests([waitingTestJson(isUrgent: true)]), RoutePaths.staff);
    await tester.tap(find.widgetWithText(NavigationDestination, 'Results'));
    await tester.pumpAndSettle();
    expect(server.lastTo(toReviewPath).queryParameters, {'page': 0, 'pageSize': 20});
    expect(find.text('Results to review'), findsOneWidget);
    expect(find.text('Rana Patient · Born 3 Feb 1990'), findsOneWidget);
    expect(find.text('Urgent result'), findsOneWidget);

    await tester.tap(find.text('Blood sugar'));
    await tester.pumpAndSettle();
    expect(find.text('Rana Patient'), findsOneWidget);
    expect(find.text('7.25 mmol/L'), findsOneWidget);
    await tester.tap(filled('Review result'));
    await tester.pumpAndSettle();
    await tester.tap(filled('Mark as reviewed'));
    await tester.pumpAndSettle();
    expect(find.text('Reviewed'), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(router.state.matchedLocation, RoutePaths.staffResults);
    expect(find.text('No results waiting'), findsOneWidget);
    // The empty panel's entrance.
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
  });

  testWidgets('a list that failed to load says so and never looks empty', (tester) async {
    final visit = withTests([waitingTestJson()])..offline = true;
    await pumpAt(tester, visit, RoutePaths.staffResults);
    expect(find.textContaining('You are offline'), findsOneWidget);
    expect(find.text('No results waiting'), findsNothing);
    visit.offline = false;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('Blood sugar'), findsOneWidget);
  });

  for (final failure in [const Failure(404, 'TEST_ORDER_NOT_FOUND'), null]) {
    final how = failure == null ? 'offline' : 'not found';
    testWidgets("another hospital's patient never stays on screen, $how", (tester) async {
      final visit = withTests([waitingTestJson()]);
      final (_, router) = await pumpAt(tester, visit, RoutePaths.staffResults, alsoWorksAt: {'h2'});
      Future<void> switchTo(String hospitalId) async {
        final container = ProviderScope.containerOf(tester.element(find.byType(NavigationBar)));
        await container.read(staffContextProvider.notifier).select(hospitalId);
        await tester.pumpAndSettle();
      }

      void failing(bool on) {
        visit.offline = on && failure == null;
        visit.refuse.clear();
        if (on && failure != null) {
          visit.refuse['GET /hospitals/h2/test-orders/to-review'] = failure;
          visit.refuse['GET /hospitals/h2/test-orders/to1'] = failure;
        }
      }

      expect(find.textContaining('Rana Patient'), findsOneWidget);
      failing(true);
      await switchTo('h2');
      expect(find.textContaining('Rana Patient'), findsNothing);
      expect(find.text('No results waiting'), findsNothing);
      expect(find.text('Try again'), findsOneWidget);

      failing(false);
      await switchTo('h1');
      expect(find.textContaining('Rana Patient'), findsOneWidget);
      router.go(RoutePaths.staffResult('to1'));
      await tester.pumpAndSettle();
      expect(find.text('7.25 mmol/L'), findsOneWidget);
      failing(true);
      await switchTo('h2');
      expect(find.textContaining('Rana Patient'), findsNothing);
      expect(find.text('7.25 mmol/L'), findsNothing);
      expect(find.text('Try again'), findsOneWidget);
    });
  }

  testWidgets('without the permission there is no tab, and the screen asks nothing of the server', (tester) async {
    final (server, _) = await pumpAt(
      tester,
      withTests([waitingTestJson()]),
      RoutePaths.staffResults,
      permissions: doctorPermissions,
    );
    expect(find.widgetWithText(NavigationDestination, 'Results'), findsNothing);
    expect(find.text('Blood sugar'), findsNothing);
    expect(server.requests.where((r) => r.path == toReviewPath), isEmpty);
  });

  testWidgets('the notification opens a stopped test with its reason, from My care too, with the list behind it', (
    tester,
  ) async {
    final visit = withTests([testOrderJson(status: 'STOPPED', closeReason: 'The sample broke')]);
    final (_, router) = await pumpAt(tester, visit, RoutePaths.staffVisits);
    final container = ProviderScope.containerOf(tester.element(find.byType(NavigationBar)));
    await container.read(careModeProvider.notifier).set(true);
    final path = await container.read(notificationOpenerProvider).open(_news('TEST_STOPPED'));
    expect(path, '/staff/results/to1');
    expect(container.read(careModeProvider), isFalse);
    router.go(path!);
    await tester.pumpAndSettle();
    expect(find.text('Stopped'), findsOneWidget);
    expect(find.text('Reason (Lina Lab): The sample broke'), findsOneWidget);
    expect(find.text('Review result'), findsNothing);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(router.state.matchedLocation, RoutePaths.staffResults);
  });

  testWidgets('the notification shows the latest of a test already open', (tester) async {
    final visit = withTests([testOrderJson(status: 'STARTED')]);
    await pumpAt(tester, visit, RoutePaths.staffResult('to1'));
    expect(find.text('Started'), findsOneWidget);
    visit.tests = [waitingTestJson()];
    final container = ProviderScope.containerOf(tester.element(find.text('Started')));
    await container.read(notificationOpenerProvider).open(_news('TEST_RESULT_SENT'));
    await tester.pumpAndSettle();
    expect(find.text('7.25 mmol/L'), findsOneWidget);
  });

  testWidgets('a test that is not found shows an error, not an empty page', (tester) async {
    await pumpAt(tester, withTests([]), RoutePaths.staffResult('to1'));
    expect(find.text('This test was not found.'), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('list and test fit a small phone with large text', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final (_, router) = await pumpAt(tester, withTests([waitingTestJson(isUrgent: true)]), RoutePaths.staffResults);
    tester.view.physicalSize = const Size(360, 640);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    router.go(RoutePaths.staffResult('to1'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
