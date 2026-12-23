import 'dart:async';

import 'package:care_track_client_mobile/config/routes/app_router.dart';
import 'package:care_track_client_mobile/config/routes/app_routes.dart';
import 'package:care_track_client_mobile/config/theme/app_theme.dart';
import 'package:care_track_client_mobile/constants/notification_rules.dart';
import 'package:care_track_client_mobile/constants/permission_codes.dart';
import 'package:care_track_client_mobile/constants/route_paths.dart';
import 'package:care_track_client_mobile/controllers/auth/auth_controller.dart';
import 'package:care_track_client_mobile/controllers/core/service_providers.dart';
import 'package:care_track_client_mobile/controllers/ui/app_toast_controller.dart';
import 'package:care_track_client_mobile/controllers/ui/clock_controller.dart';
import 'package:care_track_client_mobile/enums/notifications/notification_link_type.dart';
import 'package:care_track_client_mobile/models/notifications/app_notification.dart';
import 'package:care_track_client_mobile/models/ui/app_toast.dart';
import 'package:care_track_client_mobile/widgets/diagnostics/cancel_test_sheet.dart';
import 'package:care_track_client_mobile/widgets/diagnostics/order/order_tests_form.dart';
import 'package:care_track_client_mobile/widgets/notifications/app_toast_host.dart';
import 'package:care_track_client_mobile/widgets/pharmacy/prescribe/prescribe_form.dart';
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
import 'order_tests_test.dart' show checkList, writeOne;

/// A result arrives while the doctor is on the visit.
void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<GoRouter> pumpVisitPage(WidgetTester tester, VisitServer visit) async {
    final router = GoRouter(initialLocation: RoutePaths.staffVisit('a1'), routes: appRoutes());
    addTearDown(router.dispose);
    await pumpScreen(
      tester,
      MaterialApp.router(
        theme: AppTheme.light(),
        routerConfig: router,
        builder: (_, child) => AppToastHost(child: child!),
      ),
      (r) => r.path == '/notifications/unread-count' ? {'unreadCount': 0} : visit.answer(r),
      isApp: true,
      permissions: {...prescriberPermissions, PermissionCodes.testOrder},
      overrides: [
        appRouterProvider.overrideWithValue(router),
        authControllerProvider.overrideWith(() => FixedAuth(doctor)),
        signedInUserIdProvider.overrideWithValue(doctor.userId),
        realtimeChannelProvider.overrideWithValue(Channel()),
        nowProvider.overrideWithValue(visitNow),
      ],
    );
    return router;
  }

  Future<void> showToast(WidgetTester tester) async {
    ProviderScope.containerOf(tester.element(find.byType(AppToastHost)))
        .read(appToastProvider.notifier)
        .show(
          AppToast(
            message: 'A test result is ready to review',
            actionLabel: 'View test',
            notification: AppNotification(
              id: 'n1',
              type: 'TEST_RESULT_SENT',
              title: 'A test result is ready to review',
              linkType: NotificationLinkType.testOrder,
              linkId: 'to1',
              hospitalId: 'h1',
              read: true,
              createdAt: visitNow,
            ),
          ),
        );
    // Long enough to slide in, too short to finish a send that waits.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 750));
  }

  Future<void> openToast(WidgetTester tester) async {
    await showToast(tester);
    await tester.tap(find.text('View test'));
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  testWidgets('the order form closes, also from its last step, and what was written is still there', (tester) async {
    final router = await pumpVisitPage(tester, VisitServer(session: sessionJson()));
    await writeOne(tester);
    await checkList(tester);
    await openToast(tester);
    await tester.pumpAndSettle();
    expect(find.byType(OrderTestsForm), findsNothing);
    expect(router.state.matchedLocation, RoutePaths.staffResult('to1'));

    router.go(RoutePaths.staffVisit('a1'));
    await tester.pumpAndSettle();
    await tester.tap(filled('Order tests'));
    await tester.pumpAndSettle();
    expect(find.text('Blood sugar'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Diabetes?'), findsOneWidget);
  });

  testWidgets('a form that is sending stays, and it says why nothing opened', (tester) async {
    final visit = VisitServer(session: sessionJson());
    final router = await pumpVisitPage(tester, visit);
    await writeOne(tester);
    await checkList(tester);
    final answer = Completer<void>();
    visit.hold['POST $testsPath'] = answer.future;
    await tester.tap(find.descendant(of: find.byType(OrderTestsForm), matching: filled('Order tests')));
    await tester.pump(const Duration(milliseconds: 50));
    await openToast(tester);
    expect(find.byType(OrderTestsForm), findsOneWidget);
    expect(router.state.matchedLocation, RoutePaths.staffVisit('a1'));
    expect(find.textContaining('Something is still being saved'), findsOneWidget);

    answer.complete();
    await tester.pumpAndSettle();
    expect(find.byType(OrderTestsForm), findsNothing);
    expect(visit.tests, hasLength(1));
  });

  testWidgets('the prescribe form closes', (tester) async {
    final visit = VisitServer(
      session: sessionJson(status: 'COMPLETED', summary: 'Rest'),
    );
    final router = await pumpVisitPage(tester, visit);
    await tester.tap(filled('Prescribe').first);
    await tester.pumpAndSettle();
    expect(find.byType(PrescribeForm), findsOneWidget);
    await openToast(tester);
    await tester.pumpAndSettle();
    expect(find.byType(PrescribeForm), findsNothing);
    expect(router.state.matchedLocation, RoutePaths.staffResult('to1'));
  });

  testWidgets('one nobody opens leaves the form and its button by itself', (tester) async {
    await pumpVisitPage(tester, VisitServer(session: sessionJson())..tests = [testOrderJson()]);
    await tapLast(tester, 'Cancel test');
    await showToast(tester);
    expect(find.text('View test'), findsOneWidget);
    await tester.pump(NotificationRules.toastSeconds);
    await tester.pumpAndSettle();
    expect(find.text('View test'), findsNothing);
    expect(find.byType(CancelTestSheet), findsOneWidget);
  });

  testWidgets('a sheet closes', (tester) async {
    final router = await pumpVisitPage(tester, VisitServer(session: sessionJson())..tests = [testOrderJson()]);
    await tapLast(tester, 'Cancel test');
    expect(find.byType(CancelTestSheet), findsOneWidget);
    await openToast(tester);
    await tester.pumpAndSettle();
    expect(find.byType(CancelTestSheet), findsNothing);
    expect(router.state.matchedLocation, RoutePaths.staffResult('to1'));
  });
}
