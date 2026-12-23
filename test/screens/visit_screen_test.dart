import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import '../support/api_harness.dart';
import '../support/visit_screens.dart';
import '../support/visit_server.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('from entering the room to a started visit', (tester) async {
    final server = await pumpVisit(tester, VisitServer());
    expect(find.text('Rana Patient'), findsOneWidget);
    expect(find.text('This visit has not started yet.'), findsOneWidget);
    expect(find.text('Asthma'), findsOneWidget);
    expect(find.text('Diabetes'), findsOneWidget);
    expect(filled('Start visit'), findsNothing);

    await tester.tap(filled('Check in to Room 1'));
    await tester.pumpAndSettle();
    expect(server.lastTo(checkInPath).method, 'POST');
    expect(find.text('You are checked in to Room 1.'), findsOneWidget);

    await tester.tap(filled('Start visit'));
    await tester.pumpAndSettle();
    final start = server.requests.lastWhere((r) => r.path == sessionPath && r.method == 'POST');
    expect(start.data, {'roomId': 'r1', 'expectedAppointmentVersion': 3});
    expect(find.text('Visit started.'), findsOneWidget);
    expect(find.text('In progress'), findsOneWidget);
    expect(find.text('No treatments recorded yet'), findsOneWidget);
    expect(filled('Finish visit'), findsOneWidget);
  });

  testWidgets('a refused start says why, reads the visit again and keeps the step', (tester) async {
    final visit = VisitServer(rooms: [roomJson(status: 'CHECKED_IN')])
      ..refuse['POST $sessionPath'] = const Failure(409, 'SESSION_START_WINDOW_CLOSED');
    final server = await pumpVisit(tester, visit);
    final reads = server.requests.where((r) => r.path == visitPath).length;
    await tester.tap(filled('Start visit'));
    await tester.pumpAndSettle();
    expect(find.text("This visit can't be started now."), findsOneWidget);
    expect(server.requests.where((r) => r.path == visitPath).length, reads + 1);
    expect(filled('Start visit'), findsOneWidget);
  });

  testWidgets('starting a patient who is not checked in uses the visit words', (tester) async {
    final visit = VisitServer(rooms: [roomJson(status: 'CHECKED_IN')])
      ..refuse['POST $sessionPath'] = const Failure(409, 'APPOINTMENT_STATE_INVALID');
    await pumpVisit(tester, visit);
    await tester.tap(filled('Start visit'));
    await tester.pumpAndSettle();
    expect(find.text('The patient has not been checked in.'), findsOneWidget);
  });

  testWidgets('a visit started elsewhere opens, and still says so', (tester) async {
    final visit = VisitServer(rooms: [roomJson(status: 'CHECKED_IN')]);
    await pumpVisit(tester, visit);
    visit
      ..session = sessionJson()
      ..refuse['POST $sessionPath'] = const Failure(409, 'SESSION_ALREADY_EXISTS');
    await tester.tap(filled('Start visit'));
    await tester.pumpAndSettle();
    expect(find.text('This visit has already started.'), findsOneWidget);
    expect(filled('Finish visit'), findsOneWidget);
  });

  testWidgets('a patient not checked in, no room, and no clock-in each say what is missing', (tester) async {
    await pumpVisit(tester, VisitServer(appointment: appointmentJson(status: 'SCHEDULED')));
    expect(find.text('The patient has not been checked in.'), findsOneWidget);
    expect(filled('Check in to Room 1'), findsNothing);

    await tester.pumpWidget(const SizedBox());
    await pumpVisit(tester, VisitServer(rooms: []));
    expect(find.text('You have no room planned today. Ask the scheduler to plan one.'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await pumpVisit(tester, VisitServer(rooms: [roomJson(clockedIn: false)]));
    expect(find.text('Clock in to your shift first.'), findsOneWidget);
  });

  testWidgets('leaving the room with an open visit is refused in words', (tester) async {
    final visit = VisitServer(
      session: sessionJson(),
      rooms: [roomJson(status: 'CHECKED_IN')],
    )..refuse['POST $checkOutPath'] = const Failure(409, 'SESSION_HANDOVER_REQUIRED');
    await pumpVisit(tester, visit);
    await tester.tap(find.text('Check out'));
    await tester.pumpAndSettle();
    expect(find.text('Finish the visit or hand it over before leaving the room.'), findsOneWidget);
  });

  testWidgets('another clinician of the care team reads the visit without its actions', (tester) async {
    final visit = VisitServer(
      session: sessionJson(clinicianId: 'u9', clinicianName: 'Omar Next'),
    )..refuse['GET $visitPath'] = const Failure(403, 'ACCESS_DENIED');
    await pumpVisit(tester, visit);
    expect(find.text('Rana Patient'), findsOneWidget);
    expect(find.text('Omar Next'), findsOneWidget);
    expect(find.text('Finish visit'), findsNothing);
    expect(find.text('Add treatment'), findsNothing);
    expect(find.text('Add to history'), findsOneWidget);
  });

  testWidgets('a visit that is not theirs at all says so', (tester) async {
    final visit = VisitServer()..refuse['GET $visitPath'] = const Failure(403, 'ACCESS_DENIED');
    await pumpVisit(tester, visit);
    expect(find.text('You do not have access to this.'), findsOneWidget);
  });
}
