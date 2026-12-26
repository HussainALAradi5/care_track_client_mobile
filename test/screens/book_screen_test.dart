import 'package:care_track_client_mobile/constants/route_paths.dart';
import 'package:care_track_client_mobile/controllers/auth/auth_controller.dart';
import 'package:care_track_client_mobile/controllers/core/service_providers.dart';
import 'package:care_track_client_mobile/models/care/appointment.dart';
import 'package:care_track_client_mobile/screens/patient/book_screen.dart';
import 'package:care_track_client_mobile/widgets/care/appointment_card.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../support/api_harness.dart';
import '../support/fake_phone_alerts.dart';

String _day(int ahead) => DateTime.now().toUtc().add(Duration(days: ahead)).toIso8601String().substring(0, 10);

final _closedDay = _day(1);
final _openDay = _day(2);

/// A private clinic that is closed tomorrow and open for an hour on the day after.
class _Clinic {
  _Clinic({this.price = 12, this.doctors = 1});

  double? price;
  final int doctors;
  Object? Function()? onBook;

  Object? answer(RequestOptions r) => switch (r.path) {
    '/patients/me/hospitals' => pageOf([
      {
        'id': 'h1',
        'code': 'H1',
        'name': 'Day Clinic',
        'city': 'Manama',
        'timeZone': 'Asia/Bahrain',
        'consultationPrice': price,
      },
    ]),
    '/hospitals/h1/booking-options' || '/hospitals/h1/bookable-doctors/d1/free-times' => {
      'price': price,
      'timeZone': 'Asia/Bahrain',
      'is24Hours': false,
      'days': [
        {
          'date': _closedDay,
          'closed': true,
          'closedReason': 'Repairs',
          'referralHospitalName': 'Big One',
          'utcOffsetMinutes': 180,
        },
        {'date': _openDay, 'closed': false, 'utcOffsetMinutes': 180},
      ],
      'openTimes': [
        {'startsAt': '${_openDay}T05:00:00Z', 'endsAt': '${_openDay}T06:00:00Z'},
      ],
      'freeTimes': [
        {'startsAt': '${_openDay}T05:00:00Z', 'endsAt': '${_openDay}T05:45:00Z'},
      ],
      'own': [
        {'startsAt': '${_openDay}T05:45:00Z', 'endsAt': '${_openDay}T06:00:00Z', 'kind': 'VISIT'},
      ],
    },
    '/hospitals/h1/bookable-doctors' => pageOf([
      {'id': 'd1', 'name': 'Sara Ali', 'departmentName': 'Skin', 'onCareTeam': true},
    ], hasNext: doctors > 1),
    '/hospitals/h1/bookings' => onBook!(),
    _ => null,
  };
}

const _times = {
  'startsAt': '2026-12-16T05:00:00Z',
  'endsAt': '2026-12-16T05:30:00Z',
  'createdAt': '2026-12-01T05:00:00Z',
  'status': 'REQUESTED',
  'version': 0,
};

Future<FakeServer> _open(WidgetTester tester, _Clinic clinic) => pumpScreen(
  tester,
  const BookScreen(),
  clinic.answer,
  overrides: [authControllerProvider.overrideWith(() => FixedAuth(patient))],
);

Future<void> _next(WidgetTester tester) async {
  await tester.tap(find.text('Continue'));
  await tester.pumpAndSettle();
}

Future<void> _toReview(WidgetTester tester) async {
  await _next(tester);
  await tester.tap(find.text('Sara Ali'));
  await tester.pumpAndSettle();
  await _next(tester);
  await tester.tap(find.text('08:00'));
  await tester.pumpAndSettle();
  await _next(tester);
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('a clinic without a price says so and cannot be booked', (tester) async {
    await _open(tester, _Clinic(price: null));
    expect(find.text('Manama · Price not set yet'), findsOneWidget);
    expect(find.textContaining("hasn't set its price yet"), findsOneWidget);
    await _next(tester);
    expect(find.text('Sara Ali'), findsNothing);
  });

  testWidgets('shows price, doctor and only open times; a closed day says why', (tester) async {
    await _open(tester, _Clinic());
    expect(find.text('Manama · Consultation 12.000 BHD'), findsOneWidget);
    await _next(tester);
    expect(find.text('Your doctor'), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
    await tester.tap(find.text('Sara Ali'));
    await tester.pumpAndSettle();
    await _next(tester);
    // It opens on the first day with a free time, and lists only those.
    expect(find.text('2 free'), findsOneWidget);
    expect(find.text('08:00'), findsOneWidget);
    expect(find.text('08:15'), findsOneWidget);
    expect(find.text('08:30'), findsNothing);
    await tester.tap(find.text('All (3)'));
    await tester.pumpAndSettle();
    expect(find.text('08:30'), findsOneWidget);
    expect(find.text('Unavailable'), findsOneWidget);
    await tester.tap(find.text('My visits (1)'));
    await tester.pumpAndSettle();
    expect(find.text('08:45'), findsOneWidget);
    expect(find.text('My visit'), findsOneWidget);
    await tester.tap(find.text('Next free time'));
    await tester.pumpAndSettle();
    expect(find.text('Selected'), findsOneWidget);
    expect(find.textContaining('08:00 – 08:30'), findsOneWidget);
    await tester.tap(find.text('Closed'));
    await tester.pumpAndSettle();
    expect(find.text('Closed: Repairs'), findsOneWidget);
    expect(find.text('You can go to Big One instead.'), findsOneWidget);
  });

  testWidgets('searches when there is more than one page of doctors', (tester) async {
    final server = await _open(tester, _Clinic(doctors: 2));
    await _next(tester);
    await tester.enterText(find.byType(TextField), 'sar');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(server.lastTo('/hospitals/h1/bookable-doctors').queryParameters['q'], 'sar');
  });

  testWidgets('a changed price is shown first and sent only with a second tap', (tester) async {
    final clinic = _Clinic();
    clinic.onBook = () {
      clinic.price = 20;
      return const Failure(409, 'PRICE_CHANGED');
    };
    final server = await _open(tester, clinic);
    await _toReview(tester);
    expect(find.text('12.000 BHD, paid at the hospital'), findsOneWidget);
    await tester.tap(find.text('Send request'));
    await tester.pumpAndSettle();
    expect(server.lastTo('/hospitals/h1/bookings').data['shownPrice'], 12);
    expect(find.text('20.000 BHD, paid at the hospital'), findsOneWidget);
    expect(find.text('The price has changed. Check it before you send.'), findsWidgets);
    await tester.pumpAndSettle(const Duration(seconds: 5));
    await tester.tap(find.text('Send request'));
    await tester.pumpAndSettle();
    expect(server.lastTo('/hospitals/h1/bookings').data['shownPrice'], 20);
  });

  testWidgets('says that the request was sent, opens the requests, and offers reminders once', (tester) async {
    final phone = FakePhoneAlerts();
    final clinic = _Clinic()
      ..onBook = () => {'id': 'b1', 'code': 'B', 'hospitalId': 'h1', 'clinicianId': 'd1', ..._times};
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => const Scaffold(body: BookScreen()),
        ),
        GoRoute(
          path: RoutePaths.requests,
          builder: (_, _) => const Scaffold(body: Text('The requests')),
        ),
      ],
    );
    await pumpScreen(
      tester,
      MaterialApp.router(routerConfig: router),
      clinic.answer,
      overrides: [
        authControllerProvider.overrideWith(() => FixedAuth(patient)),
        phoneAlertsProvider.overrideWithValue(phone),
      ],
      isApp: true,
    );
    await _toReview(tester);
    await tester.tap(find.text('Send request'));
    await tester.pumpAndSettle();
    expect(find.text('The requests'), findsOneWidget);
    expect(find.byType(SnackBar), findsOneWidget);
    expect(phone.asked, 0, reason: 'the reason comes first');
    await tester.tap(find.text('Remind me'));
    await tester.pumpAndSettle();
    expect(phone.asked, 1);
    expect(find.text('Remind me'), findsNothing);
  });

  for (final (code, words) in [
    ('HOSPITAL_CLOSED_THEN', 'The hospital is closed at that time. Choose another time.'),
    ('SLOT_UNAVAILABLE', 'This time was just taken. Choose another.'),
    ('CLINICIAN_OFF_SHIFT', "The doctor doesn't work at this time. Choose another."),
  ]) {
    testWidgets('goes back to the times and loads them again after $code', (tester) async {
      final clinic = _Clinic()..onBook = () => Failure(409, code);
      final server = await _open(tester, clinic);
      await _toReview(tester);
      await tester.tap(find.text('Send request'));
      await tester.pumpAndSettle();
      expect(find.text('08:00'), findsOneWidget);
      expect(find.text('Send request'), findsNothing);
      expect(find.text(words), findsOneWidget);
      expect(server.requests.where((r) => r.path.endsWith('/free-times')), hasLength(greaterThan(1)));
    });
  }

  testWidgets('a visit that the hospital cancelled says why and offers a new booking', (tester) async {
    var again = false;
    final visit = Appointment.fromJson({
      'id': 'a1',
      'code': 'APT-1',
      'hospitalId': 'h1',
      'clinicianId': 'd1',
      'clinicianName': 'Sara Ali',
      'startsAt': '2026-12-16T05:00:00Z',
      'endsAt': '2026-12-16T05:30:00Z',
      'cancellationDeadlineAt': '2026-12-15T05:00:00Z',
      'createdAt': '2026-12-01T05:00:00Z',
      'status': 'CANCELLED',
      'version': 1,
      'timeZone': 'Asia/Bahrain',
      'utcOffsetMinutes': 180,
      'price': 12.0,
      'cancellationReason': 'Repairs',
      'cancelledByHospital': true,
      'referralHospitalName': 'Big One',
    });
    await pumpScreen(
      tester,
      AppointmentCard(appointment: visit, now: DateTime(2026, 12, 14), onBookAgain: () => again = true),
      (_) => null,
    );
    expect(find.textContaining('08:00 – 08:30'), findsOneWidget);
    expect(find.text('The hospital is closed on that day: Repairs'), findsOneWidget);
    expect(find.text('You can go to Big One instead.'), findsOneWidget);
    await tester.tap(find.text('Book again'));
    expect(again, isTrue);
  });

  testWidgets('a visit staff cancelled says for whom and why, and offers another', (tester) async {
    for (final (asker, sentence) in [
      ('HOSPITAL', 'The hospital cancelled this visit: Doctor is ill'),
      ('PATIENT', 'Cancelled as you asked: Doctor is ill'),
    ]) {
      final visit = Appointment.fromJson({
        'id': 'a1',
        'code': 'APT-1',
        'hospitalId': 'h1',
        'clinicianId': 'd1',
        'startsAt': '2026-12-16T05:00:00Z',
        'endsAt': '2026-12-16T05:30:00Z',
        'cancellationDeadlineAt': '2026-12-15T05:00:00Z',
        'createdAt': '2026-12-01T05:00:00Z',
        'status': 'CANCELLED',
        'version': 1,
        'cancellationReason': 'Doctor is ill',
        'cancellationAskedBy': asker,
      });
      await pumpScreen(
        tester,
        AppointmentCard(appointment: visit, now: DateTime(2026, 12, 14), onBookAgain: () {}),
        (_) => null,
      );
      expect(find.text(sentence), findsOneWidget);
      expect(find.text('Book again'), findsOneWidget);
    }
  });
}
