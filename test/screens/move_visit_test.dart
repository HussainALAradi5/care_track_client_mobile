import 'package:care_track_client_mobile/constants/permission_codes.dart';
import 'package:care_track_client_mobile/constants/route_paths.dart';
import 'package:care_track_client_mobile/controllers/auth/auth_controller.dart';
import 'package:care_track_client_mobile/controllers/core/service_providers.dart';
import 'package:care_track_client_mobile/controllers/notifications/notification_live_controller.dart';
import 'package:care_track_client_mobile/models/care/appointment.dart';
import 'package:care_track_client_mobile/models/care/booking.dart';
import 'package:care_track_client_mobile/screens/patient/appointments_screen.dart';
import 'package:care_track_client_mobile/screens/patient/move_visit_screen.dart';
import 'package:care_track_client_mobile/screens/staff/queue_screen.dart';
import 'package:care_track_client_mobile/widgets/care/appointment_card.dart';
import 'package:care_track_client_mobile/widgets/care/booking_card.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../support/api_harness.dart';
import 'notification_parity_test.dart' show Channel, live;

String _iso(Duration ahead) => DateTime.now().toUtc().add(ahead).toIso8601String();

final _day = _iso(const Duration(days: 3)).substring(0, 10);

Map<String, dynamic> _visit([Map<String, dynamic> changes = const {}]) => {
  'id': 'a1',
  'code': 'A1',
  'hospitalId': 'h1',
  'clinicianId': 'd1',
  'clinicianName': 'Sara Ali',
  'startsAt': '${_day}T05:00:00Z',
  'endsAt': '${_day}T05:15:00Z',
  'cancellationDeadlineAt': _iso(const Duration(days: 1)),
  'createdAt': _iso(const Duration(days: -1)),
  'status': 'SCHEDULED',
  'version': 3,
  'timeZone': 'Asia/Bahrain',
  'utcOffsetMinutes': 180,
  ...changes,
};

final _moveRequest = {'bookingId': 'b1', 'version': 2, 'startsAt': '${_day}T07:00:00Z', 'utcOffsetMinutes': 180};

final _moveBooking = {
  'id': 'b1',
  'code': 'B1',
  'hospitalId': 'h1',
  'clinicianId': 'd1',
  'clinicianName': 'Sara Ali',
  'patientName': 'Rana Patient',
  'startsAt': '${_day}T07:00:00Z',
  'endsAt': '${_day}T07:30:00Z',
  'status': 'REQUESTED',
  'version': 2,
  'timeZone': 'Asia/Bahrain',
  'utcOffsetMinutes': 180,
  'movesAppointmentId': 'a1',
  'movesFrom': '${_day}T05:00:00Z',
  'movesFromUtcOffsetMinutes': 180,
};

class _Hospital {
  Map<String, dynamic> visit = _visit();
  double price = 12;
  Object? Function()? onMove;

  Object? answer(RequestOptions r) => switch (r.path) {
    '/patients/me/hospitals' => pageOf([
      {'id': 'h1', 'code': 'H1', 'name': 'Day Clinic', 'timeZone': 'Asia/Bahrain'},
    ]),
    '/hospitals/h1/bookable-doctors/d1/free-times' => {
      'price': price,
      'timeZone': 'Asia/Bahrain',
      'is24Hours': false,
      'days': [
        {'date': _day, 'closed': false, 'utcOffsetMinutes': 180},
      ],
      'openTimes': [
        {'startsAt': '${_day}T05:00:00Z', 'endsAt': '${_day}T08:00:00Z'},
      ],
      'freeTimes': [
        {'startsAt': '${_day}T05:00:00Z', 'endsAt': '${_day}T08:00:00Z'},
      ],
      'own': <Object>[],
    },
    '/hospitals/h1/appointments/a1' => visit,
    '/hospitals/h1/patients/me/appointments' => pageOf([visit]),
    '/hospitals/h1/bookings/mine' || '/hospitals/h1/bookings' => pageOf([_moveBooking]),
    '/hospitals/h1/appointments/a1/move' => onMove!(),
    _ when r.path.startsWith('/hospitals/h1/bookings/b1/') => _moveBooking,
    _ => null,
  };
}

Future<FakeServer> _open(
  WidgetTester tester,
  _Hospital hospital,
  Widget screen, {
  Set<String> permissions = const {},
  Channel? channel,
}) => pumpScreen(
  tester,
  MaterialApp.router(
    routerConfig: GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => Scaffold(body: screen),
        ),
        GoRoute(
          path: RoutePaths.visits,
          builder: (_, _) => const Scaffold(body: Text('The visits')),
        ),
      ],
    ),
  ),
  hospital.answer,
  isApp: true,
  permissions: permissions,
  overrides: [
    authControllerProvider.overrideWith(() => FixedAuth(patient)),
    if (channel != null) realtimeChannelProvider.overrideWithValue(channel),
  ],
);

/// A button spins while its question is open, so waiting for every animation would never end.
Future<void> _tap(WidgetTester tester, String text) async {
  await tester.tap(find.text(text).last);
  for (var i = 0; i < 15; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('asks for the chosen time with the length of the visit, then opens the visits', (tester) async {
    final hospital = _Hospital()..onMove = () => _moveBooking;
    final server = await _open(tester, hospital, const MoveVisitScreen(appointmentId: 'a1'));
    expect(find.textContaining('stays until the hospital confirms'), findsOneWidget);
    expect(find.textContaining('Sara Ali'), findsOneWidget);
    await _tap(tester, 'Ask to move');
    expect(server.requests.where((r) => r.path.endsWith('/move')), isEmpty, reason: 'no time chosen yet');
    expect(
      server.lastTo('/hospitals/h1/bookable-doctors/d1/free-times').queryParameters,
      containsPair('movedAppointmentId', 'a1'),
    );
    await _tap(tester, '10:00');
    await _tap(tester, 'Ask to move');
    expect(server.lastTo('/hospitals/h1/appointments/a1/move').data, {
      'startsAt': '${_day}T07:00:00.000Z',
      'endsAt': '${_day}T07:15:00.000Z',
      'shownPrice': 12,
      'expectedVersion': 3,
    });
    expect(find.text('The visits'), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 5));
  });

  testWidgets('a changed price waits for a second tap; a changed visit is loaded again', (tester) async {
    final hospital = _Hospital();
    hospital.onMove = () {
      hospital.price = 20;
      return const Failure(409, 'PRICE_CHANGED');
    };
    await _open(tester, hospital, const MoveVisitScreen(appointmentId: 'a1'));
    await _tap(tester, '10:00');
    await _tap(tester, 'Ask to move');
    expect(find.text('20.000 BHD, paid at the hospital'), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 5));
    hospital.onMove = () {
      hospital.visit = _visit({'moveRequest': _moveRequest});
      return const Failure(409, 'MOVE_ALREADY_REQUESTED');
    };
    await _tap(tester, 'Ask to move');
    expect(find.text("This visit can't be moved"), findsOneWidget);
    expect(find.textContaining('You asked to move this to'), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 5));
  });

  testWidgets('too late to move shows no times', (tester) async {
    final hospital = _Hospital()..visit = _visit({'cancellationDeadlineAt': _iso(const Duration(hours: -1))});
    await _open(tester, hospital, const MoveVisitScreen(appointmentId: 'a1'));
    expect(find.text("This visit can't be moved"), findsOneWidget);
    expect(find.text('10:00'), findsNothing);
  });

  testWidgets('a visit with an open request shows it, and withdrawing sends its version', (tester) async {
    final hospital = _Hospital()..visit = _visit({'moveRequest': _moveRequest});
    final server = await _open(tester, hospital, const AppointmentsScreen());
    expect(find.textContaining('10:00'), findsOneWidget);
    expect(find.text('Move'), findsNothing);
    await _tap(tester, 'Withdraw');
    expect(find.text('Your visit stays at the old time.'), findsOneWidget);
    await _tap(tester, 'Withdraw');
    expect(server.lastTo('/hospitals/h1/bookings/b1/cancel').queryParameters['expectedVersion'], 2);
    await tester.pumpAndSettle(const Duration(seconds: 5));
  });

  testWidgets('a visit offers moving while cancelling is possible, and leads to the new visit after it', (
    tester,
  ) async {
    var (moved, opened) = (0, 0);
    Future<void> show(Map<String, dynamic> changes) => tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: AppointmentCard(
              appointment: Appointment.fromJson(_visit(changes)),
              now: DateTime.now(),
              onMove: () => moved++,
              onOpenMoved: () => opened++,
            ),
          ),
        ),
      ),
    );
    await show({});
    await tester.tap(find.text('Move'));
    await show({'cancellationDeadlineAt': _iso(const Duration(hours: -1))});
    expect(find.text('Move'), findsNothing);
    await show({
      'status': 'CANCELLED',
      'movedToAppointmentId': 'a2',
      'movedTo': '${_day}T07:00:00Z',
      'movedToUtcOffsetMinutes': 180,
    });
    await tester.tap(find.textContaining('Moved to'));
    expect((moved, opened), (1, 1));
  });

  testWidgets('my requests mark a move with the old time', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: BookingCard(booking: Booking.fromJson(_moveBooking))),
      ),
    );
    expect(find.text('Move'), findsOneWidget);
    expect(find.textContaining('Instead of'), findsOneWidget);
    expect(find.textContaining('08:00'), findsOneWidget);
  });

  testWidgets('staff see both times and are asked once more before a move', (tester) async {
    final server = await _open(
      tester,
      _Hospital(),
      const QueueScreen(),
      permissions: {PermissionCodes.bookingReadAll, PermissionCodes.bookingConfirm},
    );
    expect(find.textContaining('Instead of'), findsOneWidget);
    await _tap(tester, 'Confirm');
    expect(find.textContaining('is then free'), findsOneWidget);
    expect(server.requests.where((r) => r.path.endsWith('/confirm')), isEmpty);
    await _tap(tester, 'Move');
    expect(server.requests.where((r) => r.path.endsWith('/confirm')), hasLength(1));
    await tester.pumpAndSettle(const Duration(seconds: 5));
  });

  testWidgets('an open list shows the new time by itself when the hospital moved the visit', (tester) async {
    final (hospital, channel) = (_Hospital()..visit = _visit({'moveRequest': _moveRequest}), Channel());
    final screen = Consumer(
      builder: (_, ref, child) {
        ref.watch(notificationLiveProvider);
        return child!;
      },
      child: const AppointmentsScreen(),
    );
    await _open(tester, hospital, screen, channel: channel);
    expect(find.textContaining('You asked to move'), findsOneWidget);
    hospital.visit = _visit({'startsAt': '${_day}T07:00:00Z', 'endsAt': '${_day}T07:15:00Z'});
    channel.notifications.add(live(true, linkType: 'APPOINTMENT'));
    await tester.pumpAndSettle();
    expect(find.textContaining('You asked to move'), findsNothing);
    expect(find.textContaining('10:00'), findsOneWidget);
  });
}
