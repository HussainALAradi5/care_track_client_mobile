import 'package:care_track_client_mobile/controllers/auth/auth_controller.dart';
import 'package:care_track_client_mobile/controllers/ui/clock_controller.dart';
import 'package:care_track_client_mobile/models/identity/session_user.dart';
import 'package:care_track_client_mobile/screens/staff/visit_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'api_harness.dart';
import 'visit_server.dart';

/// The clinician's visit screen on [visit], at [visitNow].
Future<FakeServer> pumpVisit(
  WidgetTester tester,
  VisitServer visit, {
  SessionUser user = doctor,
  Set<String> permissions = doctorPermissions,
}) => pumpScreen(
  tester,
  const VisitScreen(appointmentId: 'a1'),
  visit.answer,
  permissions: permissions,
  overrides: [
    authControllerProvider.overrideWith(() => FixedAuth(user)),
    nowProvider.overrideWithValue(visitNow),
  ],
);

Finder filled(String label) => find.widgetWithText(FilledButton, label);

/// Taps the last button with this label: a sheet's own action has the same words as the one that opened it.
Future<void> tapLast(WidgetTester tester, String label) async {
  await tester.tap(find.text(label).last);
  await tester.pumpAndSettle();
}
