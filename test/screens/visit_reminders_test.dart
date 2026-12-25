import 'package:care_track_client_mobile/app.dart';
import 'package:care_track_client_mobile/controllers/auth/auth_controller.dart';
import 'package:care_track_client_mobile/controllers/care/patient_context_controller.dart';
import 'package:care_track_client_mobile/controllers/core/service_providers.dart';
import 'package:care_track_client_mobile/controllers/identity/care_mode_controller.dart';
import 'package:care_track_client_mobile/controllers/notifications/notification_opener.dart';
import 'package:care_track_client_mobile/enums/notifications/notification_link_type.dart';
import 'package:care_track_client_mobile/models/identity/session_user.dart';
import 'package:care_track_client_mobile/models/notifications/app_notification.dart';
import 'package:care_track_client_mobile/models/notifications/visit_alert_target.dart';
import 'package:care_track_client_mobile/screens/patient/appointments_screen.dart';
import 'package:care_track_client_mobile/widgets/notifications/preferences/notification_preferences_section.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/notifications/notification_preferences_test.dart' show preferencesJson;
import '../support/api_harness.dart';
import '../support/fake_phone_alerts.dart';
import 'notification_parity_test.dart' show Channel;

Map<String, Object?> hospital(String id) => {
  'id': id,
  'code': id,
  'name': 'Hospital $id',
  'city': 'Manama',
  'timeZone': 'Asia/Bahrain',
};

Object? server(RequestOptions r) => switch (r.path) {
  '/patients/me/hospitals' => pageOf([hospital('h1'), hospital('h2')]),
  '/patients/me/visit-reminders' => [reminderJson()],
  '/notifications/preferences' => preferencesJson(),
  '/notifications/unread-count' => {'unreadCount': 0},
  '/privacy/notices/mine' => const [],
  _ => r.path.contains('privacy') || r.path.contains('children') ? const [] : pageOf(const []),
};

Future<FakeServer> pumpApp(WidgetTester tester, FakePhoneAlerts phone, SessionUser? user) => pumpScreen(
  tester,
  const CareTrackApp(),
  server,
  isApp: true,
  overrides: [
    authControllerProvider.overrideWith(() => FixedAuth(user)),
    phoneAlertsProvider.overrideWithValue(phone),
    realtimeChannelProvider.overrideWithValue(Channel()),
  ],
);

ProviderContainer containerOf(WidgetTester tester) =>
    ProviderScope.containerOf(tester.element(find.byType(AppointmentsScreen)));

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('an alert that started the app opens the visits at its hospital', (tester) async {
    final phone = FakePhoneAlerts(
      allowed: true,
      openedWith: const VisitAlertTarget(personId: 'u1', hospitalId: 'h2').toPayload(),
    );
    await pumpApp(tester, phone, patient);
    expect(find.byType(AppointmentsScreen), findsOneWidget);
    expect(containerOf(tester).read(selectedHospitalProvider)?.id, 'h2');
    expect(phone.planned, hasLength(1));
  });

  testWidgets('an alert tapped before signing in opens the visits afterwards', (tester) async {
    final phone = FakePhoneAlerts(
      allowed: true,
      openedWith: const VisitAlertTarget(personId: 'u1', hospitalId: 'h2').toPayload(),
    );
    await pumpApp(tester, phone, null);
    expect(find.byType(AppointmentsScreen), findsNothing);
    final container = ProviderScope.containerOf(tester.element(find.byType(Navigator).first));
    (container.read(authControllerProvider.notifier) as FixedAuth).become(patient);
    // Without time passing, the app learns who signed in while it draws, as on a phone.
    await tester.pump();
    await tester.pumpAndSettle();
    expect(find.byType(AppointmentsScreen), findsOneWidget);
    expect(containerOf(tester).read(selectedHospitalProvider)?.id, 'h2');
  });

  testWidgets('tapped while the app is open at work, it opens the own care of a doctor', (tester) async {
    final phone = FakePhoneAlerts(allowed: true);
    await pumpApp(tester, phone, doctor);
    expect(find.byType(AppointmentsScreen), findsNothing);
    phone.tap!(const VisitAlertTarget(personId: 'u2', hospitalId: 'h2').toPayload());
    await tester.pump();
    await tester.pumpAndSettle();
    expect(find.byType(AppointmentsScreen), findsOneWidget);
    expect(containerOf(tester).read(careModeProvider), isTrue);
  });

  testWidgets('the message in the inbox opens the own care of a doctor too', (tester) async {
    final phone = FakePhoneAlerts(allowed: true);
    await pumpApp(tester, phone, doctor);
    final container = ProviderScope.containerOf(tester.element(find.byType(Navigator).first));
    final news = AppNotification(
      id: 'n1',
      type: 'VISIT_REMINDER',
      title: 'You have a visit coming up',
      linkType: NotificationLinkType.appointment,
      linkId: 'a1',
      hospitalId: 'h2',
      read: true,
      createdAt: DateTime(2027),
    );
    expect(await container.read(notificationOpenerProvider).open(news), '/visits');
    expect(container.read(careModeProvider), isTrue);
    await tester.pumpAndSettle();
  });

  testWidgets('My profile says whether the phone shows them and turns them on', (tester) async {
    final phone = FakePhoneAlerts();
    Future<void> show() => pumpScreen(
      tester,
      const NotificationPreferencesSection(),
      server,
      overrides: [
        authControllerProvider.overrideWith(() => FixedAuth(patient)),
        phoneAlertsProvider.overrideWithValue(phone),
      ],
    );
    await show();
    expect(find.text('This phone does not show visit reminders'), findsOneWidget);
    await tester.tap(find.text('Turn on'));
    await tester.pumpAndSettle();
    expect(phone.asked, 1);
    expect(find.text('This phone shows visit reminders'), findsOneWidget);
    expect(find.text('Turn on'), findsNothing);
  });
}
