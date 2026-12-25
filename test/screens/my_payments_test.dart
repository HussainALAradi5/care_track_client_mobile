import 'package:care_track_client_mobile/config/routes/app_routes.dart';
import 'package:care_track_client_mobile/config/theme/app_theme.dart';
import 'package:care_track_client_mobile/constants/route_paths.dart';
import 'package:care_track_client_mobile/controllers/auth/auth_controller.dart';
import 'package:care_track_client_mobile/controllers/core/service_providers.dart';
import 'package:care_track_client_mobile/controllers/ui/clock_controller.dart';
import 'package:care_track_client_mobile/enums/notifications/notification_link_type.dart';
import 'package:care_track_client_mobile/utilities/notifications/notification_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../support/api_harness.dart';
import '../support/visit_server.dart';
import 'notification_parity_test.dart' show Channel;

const _hospital = {'id': 'h1', 'code': 'H1', 'name': 'Manama Day Clinic', 'timeZone': 'Asia/Bahrain'};

const _charge = {
  'id': 'c1',
  'hospitalName': 'Manama Day Clinic',
  'utcOffsetMinutes': 180,
  'chargeableType': 'CONSULTATION',
  'amount': 12,
  'outstanding': 7,
  'createdAt': '2026-12-20T08:00:00Z',
};

Map<String, dynamic> _receipt({String? cancelledAt, num refunded = 0}) => {
  'id': 'r1',
  'number': 'RCP-MDC-000001',
  'hospitalName': 'Manama Day Clinic',
  'hospitalAddress': 'Road 1',
  'hospitalCity': 'Manama',
  'timeZone': 'Asia/Bahrain',
  'utcOffsetMinutes': 180,
  'patientName': 'Sara Ali',
  'amount': 5,
  'refundedAmount': refunded,
  'method': 'CARD',
  'reference': '4711',
  'takenByName': 'Noor',
  'paidAt': '2026-12-24T21:30:00Z',
  'cancelledAt': cancelledAt,
  'lines': [
    {
      'chargeableType': 'CONSULTATION',
      'chargedAt': '2026-12-20T08:00:00Z',
      'chargeAmount': 12,
      'amount': 5,
      'outstanding': 7,
    },
  ],
};

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<void> pumpAt(WidgetTester tester, String path, {List<Object> charges = const [], Object? receipt}) async {
    final router = GoRouter(initialLocation: path, routes: appRoutes());
    addTearDown(router.dispose);
    await pumpScreen(
      tester,
      MaterialApp.router(theme: AppTheme.light(), routerConfig: router),
      (r) => switch (r.path) {
        '/patients/me/charges' => pageOf(charges),
        '/patients/me/receipts' => pageOf([?receipt]),
        '/patients/me/receipts/r1' => receipt,
        '/patients/me/hospitals' => pageOf([_hospital]),
        '/notifications/unread-count' => {'unreadCount': 0},
        _ => pageOf(const []),
      },
      overrides: [
        authControllerProvider.overrideWith(() => FixedAuth(patient)),
        signedInUserIdProvider.overrideWithValue(patient.userId),
        realtimeChannelProvider.overrideWithValue(Channel()),
        nowProvider.overrideWithValue(visitNow),
      ],
    );
  }

  testWidgets('Overview says what is open and leads to the payments and one receipt', (tester) async {
    await pumpAt(tester, RoutePaths.home, charges: [_charge], receipt: _receipt());
    await tester.scrollUntilVisible(find.text('1 payment is open'), 200, scrollable: find.byType(Scrollable).first);
    await tester.tap(find.text('1 payment is open'));
    await tester.pumpAndSettle();
    expect(find.textContaining('7.000 of 12.000 BHD', findRichText: true), findsOneWidget);
    expect(find.text('Pay at the desk of the hospital.'), findsOneWidget);

    await tester.tap(find.text('5.000 BHD'));
    await tester.pumpAndSettle();
    for (final text in ['RCP-MDC-000001', 'Sara Ali', 'Card', '4711', 'Noor', 'Still to pay today', '7.000 BHD']) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
    // The day and time of the hospital, which are not those of UTC.
    expect(find.textContaining('25 Dec 2026 · 00:30'), findsOneWidget);
  });

  testWidgets('nothing to pay, and a cancelled receipt says it does not count', (tester) async {
    await pumpAt(tester, RoutePaths.payments, receipt: _receipt(cancelledAt: '2026-12-24T22:00:00Z'));
    expect(find.text('Nothing to pay'), findsOneWidget);
    expect(find.text('Cancelled'), findsOneWidget);

    await tester.tap(find.text('5.000 BHD'));
    await tester.pumpAndSettle();
    expect(find.textContaining("doesn't count"), findsOneWidget);
    expect(find.text('Still to pay today'), findsNothing);
  });

  testWidgets('money given back is shown', (tester) async {
    await pumpAt(tester, RoutePaths.receipt('r1'), receipt: _receipt(refunded: 2));
    expect(find.text('Given back'), findsOneWidget);
    expect(find.text('2.000 BHD'), findsOneWidget);
  });

  test('a payment message opens its receipt, also for staff', () {
    for (final staff in [true, false]) {
      expect(notificationRoute(NotificationLinkType.payment, staff: staff, linkId: 'r1'), '/payments/r1');
      expect(notificationRoute(NotificationLinkType.refund, staff: staff, linkId: 'x'), '/payments');
    }
  });
}
