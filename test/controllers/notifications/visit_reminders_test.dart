import 'dart:async';

import 'package:care_track_client_mobile/constants/app_constants.dart';
import 'package:care_track_client_mobile/controllers/auth/auth_controller.dart';
import 'package:care_track_client_mobile/controllers/core/service_providers.dart';
import 'package:care_track_client_mobile/controllers/guardians/acting_controller.dart';
import 'package:care_track_client_mobile/controllers/notifications/opened_alert_controller.dart';
import 'package:care_track_client_mobile/controllers/notifications/reminder_permission_controller.dart';
import 'package:care_track_client_mobile/controllers/notifications/visit_reminders_controller.dart';
import 'package:care_track_client_mobile/controllers/ui/language_controller.dart';
import 'package:care_track_client_mobile/enums/ui/app_language.dart';
import 'package:care_track_client_mobile/l10n/texts.dart';
import 'package:care_track_client_mobile/models/guardians/child_in_care.dart';
import 'package:care_track_client_mobile/models/identity/session_user.dart';
import 'package:care_track_client_mobile/models/notifications/visit_alert_target.dart';
import 'package:care_track_client_mobile/services/api/api_client.dart';
import 'package:care_track_client_mobile/services/auth/auth_service.dart';
import 'package:care_track_client_mobile/services/auth/token_storage.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../support/api_harness.dart';
import '../../support/fake_phone_alerts.dart';

/// A stored sign-in that the server could not check, for want of a connection.
class Unreachable extends AuthController {
  @override
  Future<SessionUser?> build() async => throw StateError('no connection');
}

class KeptSignIn extends AuthService {
  KeptSignIn(this.signedIn) : super(const FlutterAppAuth(), TokenStorage(const FlutterSecureStorage()));

  @override
  final bool signedIn;
}

Future<ProviderContainer> start(
  FakePhoneAlerts phone,
  FakeServer server, {
  AuthController Function()? auth,
  bool isSignInKept = true,
}) async {
  SharedPreferences.setMockInitialValues({});
  final container = ProviderContainer(
    retry: (_, _) => null,
    overrides: [
      sharedPreferencesProvider.overrideWithValue(await SharedPreferences.getInstance()),
      arabicOfferedProvider.overrideWithValue(true),
      phoneAlertsProvider.overrideWithValue(phone),
      apiClientProvider.overrideWith(
        (ref) => ApiClient(FakeTokens(), dio: dioFor(server), actingFor: () => ref.read(childInCareProvider)?.id),
      ),
      authServiceProvider.overrideWithValue(KeptSignIn(isSignInKept)),
      authControllerProvider.overrideWith(auth ?? () => FixedAuth(patient)),
    ],
  );
  addTearDown(container.dispose);
  addTearDown(() => useTexts(const Locale('en')));
  container.listen(visitRemindersProvider, (_, _) {});
  container.listen(alertToOpenProvider, (_, _) {});
  await settle();
  return container;
}

/// Long enough for what must not happen.
Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 100));

/// The first call is slower on a busy machine, so wait for what must happen instead of for a fixed time.
Future<void> until(bool Function() isDone) async {
  for (var i = 0; i < 200 && !isDone(); i++) {
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
  expect(isDone(), isTrue);
}

FixedAuth authOf(ProviderContainer container) => container.read(authControllerProvider.notifier) as FixedAuth;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('plans what the server lists, and signing out takes it away', () async {
    final phone = FakePhoneAlerts();
    final server = FakeServer((_) => [reminderJson(isDayBefore: false), reminderJson(isQuiet: true)]);
    final container = await start(phone, server);
    await until(() => phone.planned.isNotEmpty);
    expect(server.requests.single.path, '/patients/me/visit-reminders');
    expect([for (final alert in phone.planned) alert.isQuiet], [false, true]);
    expect(phone.planned.first.showAt, DateTime.utc(2027, 1, 6, 15));

    await authOf(container).signOutLocally();
    await settle();
    expect(phone.planned, isEmpty);
    expect(phone.cleared, 1);
    await container.read(visitRemindersProvider.notifier).sync();
    expect(server.requests, hasLength(1), reason: 'nobody is signed in');
  });

  test('without an answer the alerts stay', () async {
    final phone = FakePhoneAlerts();
    var isDown = false;
    final container = await start(phone, FakeServer((_) => isDown ? const Failure(500, 'BOOM') : [reminderJson()]));
    await until(() => phone.planned.isNotEmpty);
    isDown = true;
    await container.read(visitRemindersProvider.notifier).sync();
    expect(phone.planned, hasLength(1));
  });

  test('a start without a connection keeps them, a refused sign-in does not', () async {
    final offline = FakePhoneAlerts();
    await start(offline, FakeServer((_) => const []), auth: Unreachable.new);
    await settle();
    expect(offline.cleared, 0);
    final refused = FakePhoneAlerts();
    await start(refused, FakeServer((_) => const []), auth: Unreachable.new, isSignInKept: false);
    await until(() => refused.cleared == 1);
  });

  test('an answer that comes after signing out plans nothing', () async {
    final phone = FakePhoneAlerts();
    final answer = Completer<Object?>();
    final container = await start(phone, FakeServer((_) => answer.future));
    await authOf(container).signOutLocally();
    answer.complete([reminderJson()]);
    await settle();
    expect(phone.planned, isEmpty);
  });

  test('another language writes them again', () async {
    final phone = FakePhoneAlerts();
    final container = await start(
      phone,
      FakeServer((r) => r.path.contains('language') ? const Failure(500, 'BOOM') : [reminderJson()]),
    );
    await until(() => phone.planned.isNotEmpty);
    expect(phone.planned.single.title, 'Visit reminder');
    await container.read(languageProvider.notifier).choose(AppLanguage.arabic);
    await until(() => phone.planned.single.title == 'تذكير بزيارة');
  });

  test('the list is the person\'s whole family, also while they look at one child', () async {
    final server = FakeServer((_) => [reminderJson(child: 'c1')]);
    final container = await start(FakePhoneAlerts(), server);
    container
        .read(actingChoiceProvider.notifier)
        .choose(ChildInCare(id: 'c1', name: 'Sara', birthDate: DateTime(2018), organizationIds: const {'o1'}));
    expect(container.read(childInCareProvider)?.id, 'c1');
    await container.read(visitRemindersProvider.notifier).sync();
    expect(server.requests.last.headers, isNot(contains('X-Acting-For')));
  });

  test('a device without alerts asks the server nothing', () async {
    final server = FakeServer((_) => const []);
    await start(FakePhoneAlerts(isSupported: false), server);
    expect(server.requests, isEmpty);
  });

  test('a tapped alert waits for its person and never opens for another', () async {
    final payload = const VisitAlertTarget(personId: 'u1', hospitalId: 'h2').toPayload();
    final own = await start(FakePhoneAlerts(openedWith: payload), FakeServer((_) => const []));
    expect(own.read(alertToOpenProvider)?.hospitalId, 'h2');
    final other = await start(
      FakePhoneAlerts(openedWith: payload),
      FakeServer((_) => const []),
      auth: () => FixedAuth(doctor),
    );
    expect(other.read(alertToOpenProvider), isNull);
  });

  test('the reason is shown once, and the phone asks once; later its settings open', () async {
    final phone = FakePhoneAlerts();
    final container = await start(phone, FakeServer((_) => const []));
    final permission = container.read(reminderPermissionProvider);
    expect(await permission.takeOffer(), isTrue);
    expect(await permission.takeOffer(), isFalse);
    await permission.turnOn();
    expect((phone.asked, phone.settingsOpened), (1, 0));
    phone.allowed = false;
    await permission.turnOn();
    expect((phone.asked, phone.settingsOpened), (1, 1));
    expect(container.read(sharedPreferencesProvider).getBool(AppConstants.remindersOfferedKey), isTrue);
  });

  test('nothing is offered where the phone already allows alerts or has none', () async {
    for (final phone in [FakePhoneAlerts(allowed: true), FakePhoneAlerts(isSupported: false)]) {
      final container = await start(phone, FakeServer((_) => const []));
      expect(await container.read(reminderPermissionProvider).takeOffer(), isFalse);
    }
  });
}
