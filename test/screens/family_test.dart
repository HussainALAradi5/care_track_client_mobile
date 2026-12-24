import 'package:care_track_client_mobile/app.dart';
import 'package:care_track_client_mobile/controllers/auth/auth_controller.dart';
import 'package:care_track_client_mobile/enums/identity/care_state.dart';
import 'package:care_track_client_mobile/enums/identity/user_type.dart';
import 'package:care_track_client_mobile/middlewares/acting_interceptor.dart';
import 'package:care_track_client_mobile/models/identity/session_user.dart';
import 'package:care_track_client_mobile/widgets/layout/patient_shell.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:care_track_client_mobile/controllers/guardians/acting_controller.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:care_track_client_mobile/controllers/identity/care_mode_controller.dart';
import 'package:care_track_client_mobile/models/guardians/child_in_care.dart';

import '../support/api_harness.dart';
import '../support/family_json.dart';

const actingFor = ActingInterceptor.header;

Map<String, dynamic> hospitalJson(String id, String name) => {
  'id': id,
  'code': id,
  'name': name,
  'city': null,
  'timeZone': 'Asia/Bahrain',
};

Map<String, dynamic> documentJson(String title) => {
  'id': title,
  'code': 'D',
  'hospitalId': 'h1',
  'hospitalName': 'Dev Hospital',
  'appointmentId': 'a1',
  'patientId': 'p1',
  'patientName': 'P',
  'authorId': 'd1',
  'authorName': 'Dana Doctor',
  'kind': 'MEDICAL_REPORT',
  'title': title,
  'body': 'Text',
  'restFrom': null,
  'restTo': null,
  'issuedAt': '2026-11-01T09:00:00Z',
  'createdAt': '2026-11-01T09:00:00Z',
  'version': 0,
};

/// The server's memory of one parent's family.
class FamilyServer {
  List<Map<String, dynamic>> children = [myChildJson()];
  bool isEnded = false;
  Object? Function(RequestOptions request)? also;

  Object? answer(RequestOptions r) {
    final special = also?.call(r);
    if (special != null) return special;
    final child = r.headers[actingFor];
    if (child != null && isEnded) return const Failure(403, 'ACTING_NOT_ALLOWED');
    return switch (r.path) {
      '/guardians/me/children' => children,
      '/patients/me/hospitals' => pageOf([hospitalJson('h1', child == null ? 'Parent Clinic' : 'Child Clinic')]),
      '/patients/me/documents' => pageOf([documentJson(child == null ? 'Parent letter' : 'Child letter')]),
      '/patients/me/next-of-kin' => noKinJson,
      '/privacy/notices/due' => <Object>[],
      '/notifications/unread-count' => {'unreadCount': 0},
      _ => pageOf([]),
    };
  }
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<FakeServer> start(WidgetTester tester, FamilyServer family, {SessionUser user = patient}) => pumpScreen(
    tester,
    const CareTrackApp(),
    family.answer,
    isApp: true,
    overrides: [authControllerProvider.overrideWith(() => FixedAuth(user))],
  );

  Future<void> switchTo(WidgetTester tester, String name) async {
    await tester.tap(find.byType(ActionChip));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ListTile, name));
    await tester.pumpAndSettle();
  }

  testWidgets("switching shows only the child's care, and back only the person's", (tester) async {
    final server = await start(tester, FamilyServer());
    await tester.tap(find.text('Documents'));
    await tester.pumpAndSettle();
    expect(find.text('Parent letter'), findsOneWidget);

    await switchTo(tester, 'Sara Child');
    expect(find.text('Care of Sara Child'), findsOneWidget);
    expect(find.text('You are looking after Sara Child, 8 years'), findsOneWidget);
    expect(find.text('Child Clinic'), findsOneWidget);
    expect(server.lastTo('/patients/me/hospitals').headers[actingFor], 'sara');

    await tester.tap(find.text('Documents'));
    await tester.pumpAndSettle();
    expect(find.text('Child letter'), findsOneWidget);
    expect(find.text('Parent letter'), findsNothing);

    await tester.tap(find.text('Back to me'));
    await tester.pumpAndSettle();
    expect(find.text('Care of Sara Child'), findsNothing);
    expect(find.text('Parent Clinic'), findsOneWidget);
    expect(find.byType(PatientShell), findsOneWidget);
    expect(server.lastTo('/patients/me/hospitals').headers[actingFor], isNull);
    expect(
      server.requests.where((r) => r.path.startsWith('/guardians/') && r.headers[actingFor] != null),
      isEmpty,
      reason: 'the list of children is about the account',
    );
  });

  testWidgets("nothing of the child stays when the hospital ends the access", (tester) async {
    final family = FamilyServer();
    await start(tester, family);
    await switchTo(tester, 'Sara Child');
    family
      ..isEnded = true
      ..children = [myChildJson(status: 'ENDED')];
    await tester.tap(find.text('Documents'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Sara Child'), findsNothing);
    expect(find.text('Parent Clinic'), findsOneWidget);
    expect(find.text('You can no longer act for this child. These are your own pages.'), findsOneWidget);
  });

  testWidgets('My family opens a child, adds one, and ends the care of one', (tester) async {
    final family = FamilyServer()
      ..children = [myChildJson(), myChildJson(childId: 'omar', name: 'Omar Child', status: 'WAITING')];
    final server = await start(tester, family);
    await tester.tap(find.byType(ActionChip));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ListTile, 'My family'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Bring your ID'), findsOneWidget);

    await tester.tap(find.text('Withdraw'));
    await letSheetOpen(tester);
    family.children = [myChildJson()];
    await tester.tap(find.text('Withdraw').last);
    await tester.pumpAndSettle();
    expect(server.lastTo('/guardians/me/children/omar-h1/end').method, 'POST');
    expect(find.text('Omar Child'), findsNothing);

    await tester.tap(find.widgetWithText(FilledButton, 'Open'));
    await tester.pumpAndSettle();
    expect(find.text('Care of Sara Child'), findsOneWidget);
  });

  testWidgets('news about a child opens as the child', (tester) async {
    final family = FamilyServer()
      ..also = (r) => r.path == '/notifications'
          ? pageOf([
              {
                'id': 'n1',
                'type': 'TEST_RESULT_READY',
                'titleKey': 'k',
                'title': 'A test result is ready for Sara Child',
                'linkType': 'TEST_RESULT',
                'linkId': null,
                'hospitalId': 'h1',
                'aboutPatientId': 'sara',
                'read': true,
                'readAt': null,
                'createdAt': '2026-11-09T09:00:00Z',
              },
            ])
          : null;
    final server = await start(tester, family);
    await tester.tap(find.byIcon(Icons.notifications_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.text('A test result is ready for Sara Child'));
    await tester.pumpAndSettle();
    expect(find.textContaining('You are looking after Sara Child'), findsOneWidget);
    expect(server.lastTo('/patients/me/test-orders').headers[actingFor], 'sara');
  });

  testWidgets('a missing birth date is asked once, before anything else of the patient', (tester) async {
    const unknown = SessionUser(
      userId: 'u1',
      name: 'Rana Patient',
      userType: UserType.patient,
      careState: CareState.birthDateMissing,
    );
    final family = FamilyServer()
      ..also = (r) => r.path == '/patients/me/birth-date'
          ? {'userId': 'u1', 'name': 'Rana Patient', 'userType': 'PATIENT', 'careState': 'UNDER_AGE', 'adultAge': 18}
          : null;
    final server = await start(tester, family, user: unknown);
    expect(find.text('When were you born?'), findsOneWidget);
    expect(server.requests.where((r) => r.path.startsWith('/patients/')), isEmpty);

    await tester.tap(find.text('Birth date'), warnIfMissed: false);
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save and continue'));
    await letSheetOpen(tester);
    expect(find.text('No, change it'), findsOneWidget);
    await tester.tap(find.text('Yes, save it'));
    await tester.pumpAndSettle();
    expect(server.lastTo('/patients/me/birth-date').data, {'birthDate': '${DateTime.now().year - 30}-01-01'});
    expect(find.text('A parent or guardian looks after your care here'), findsOneWidget);
  });

  testWidgets('at work the person is themself, whoever they looked after', (tester) async {
    final server = await start(tester, FamilyServer(), user: doctor);
    final container = ProviderScope.containerOf(tester.element(find.byType(Scaffold).first));
    final child = ChildInCare(id: 'sara', name: 'Sara', birthDate: DateTime(2020), organizationIds: const {});
    container.read(actingChoiceProvider.notifier).choose(child);
    expect(container.read(childInCareProvider), isNull);
    expect(container.read(carePatientIdProvider), doctor.userId);
    expect(server.requests.where((r) => r.headers[actingFor] != null), isEmpty);
    await container.read(careModeProvider.notifier).set(true);
    expect(container.read(childInCareProvider), child);
    await tester.pumpAndSettle();
  });
}
