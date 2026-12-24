import 'package:care_track_client_mobile/app.dart';
import 'package:care_track_client_mobile/constants/app_constants.dart';
import 'package:care_track_client_mobile/controllers/auth/auth_controller.dart';
import 'package:care_track_client_mobile/controllers/care/patient_context_controller.dart';
import 'package:care_track_client_mobile/controllers/core/service_providers.dart';
import 'package:care_track_client_mobile/controllers/ui/language_controller.dart';
import 'package:care_track_client_mobile/enums/identity/user_type.dart';
import 'package:care_track_client_mobile/enums/ui/app_language.dart';
import 'package:care_track_client_mobile/l10n/texts.dart';
import 'package:care_track_client_mobile/models/identity/session_user.dart';
import 'package:care_track_client_mobile/services/api/api_client.dart';
import 'package:care_track_client_mobile/utilities/time/dates.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../support/api_harness.dart';

/// Signed out until [enter]; remembers which languages were saved to the account.
class FakeAuth extends AuthController {
  final saved = <AppLanguage>[];
  bool isRefusing = false;

  @override
  Future<SessionUser?> build() async => null;

  void enter({AppLanguage? language}) =>
      state = AsyncData(SessionUser(userId: 'u1', name: 'Sara Ahmed', userType: UserType.patient, language: language));

  @override
  Future<void> setLanguage(AppLanguage language) async {
    if (isRefusing) throw StateError('no connection');
    saved.add(language);
  }
}

void main() {
  late FakeAuth auth;
  late SharedPreferences preferences;

  Future<ProviderContainer> open({
    Map<String, Object> stored = const {},
    bool isOffered = true,
    List<Override> overrides = const [],
  }) async {
    SharedPreferences.setMockInitialValues(stored);
    preferences = await SharedPreferences.getInstance();
    auth = FakeAuth();
    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(preferences),
        arabicOfferedProvider.overrideWithValue(isOffered),
        authControllerProvider.overrideWith(() => auth),
        ...overrides,
      ],
    );
    addTearDown(container.dispose);
    container.listen(languageProvider, (_, _) {});
    await container.read(authControllerProvider.future);
    return container;
  }

  setUp(() => addTearDown(() => useTexts(const Locale('en'))));

  test('is English where Arabic is switched off, whatever was kept', () async {
    final container = await open(stored: {AppConstants.languageKey: 'AR'}, isOffered: false);
    expect(container.read(languageProvider), AppLanguage.english);
  });

  test('opens in the language kept on the phone', () async {
    final container = await open(stored: {AppConstants.languageKey: 'AR'});
    expect(container.read(languageProvider), AppLanguage.arabic);
    expect(texts.commonSignIn, 'تسجيل الدخول');
  });

  test("follows the account's language and keeps it on the phone", () async {
    final container = await open();
    auth.enter(language: AppLanguage.arabic);
    await pumpEventQueue();
    expect(container.read(languageProvider), AppLanguage.arabic);
    expect(preferences.getString(AppConstants.languageKey), 'AR');
    expect(auth.saved, isEmpty);
  });

  test('saves a choice made before signing in to the account, once', () async {
    final container = await open();
    expect(await container.read(languageProvider.notifier).choose(AppLanguage.arabic), isTrue);
    expect(auth.saved, isEmpty);
    auth.enter(language: AppLanguage.english);
    await pumpEventQueue();
    expect(auth.saved, [AppLanguage.arabic]);
    expect(container.read(languageProvider), AppLanguage.arabic);
    expect(preferences.getBool(AppConstants.languageChosenKey), isNull);
  });

  test('says so when the choice could not be saved, and still uses it', () async {
    final container = await open();
    auth
      ..enter()
      ..isRefusing = true;
    expect(await container.read(languageProvider.notifier).choose(AppLanguage.arabic), isFalse);
    expect(container.read(languageProvider), AppLanguage.arabic);
  });

  test('asks for names in the language of the app, and again when it changes', () async {
    final server = FakeServer((_) => pageOf([]));
    final container = await open(
      overrides: [apiClientProvider.overrideWith((_) => ApiClient(FakeTokens(), dio: dioFor(server)))],
    );
    auth.enter();
    container.listen(patientContextProvider, (_, _) {});
    await container.read(patientContextProvider.future);
    expect(server.requests.last.headers['Accept-Language'], 'en');

    await container.read(languageProvider.notifier).choose(AppLanguage.arabic);
    await container.read(patientContextProvider.future);
    expect(server.requests.last.path, server.requests.first.path);
    expect(server.requests.last.headers['Accept-Language'], 'ar');
  });

  test('Arabic dates have Arabic names and the digits 0-9, and dates for the server never change', () async {
    await open(stored: {AppConstants.languageKey: 'AR'});
    final day = DateTime(2026, 11, 5, 16, 30);
    expect(calendarDay(day), contains('نوفمبر'));
    expect(calendarDay(day), contains('2026'));
    expect(shortDateTime(day), contains('16:30'));
    expect(isoDay(day), '2026-11-05');
  });

  testWidgets('the button on the sign-in screen redraws the whole app from right to left', (tester) async {
    final container = await open();
    await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const CareTrackApp()));
    await tester.pumpAndSettle();
    expect(find.text('Sign in'), findsOneWidget);

    await tester.tap(find.text('العربية'));
    await tester.pumpAndSettle();
    expect(find.text('تسجيل الدخول'), findsOneWidget);
    expect(find.text('Sign in'), findsNothing);
    expect(Directionality.of(tester.element(find.text('تسجيل الدخول'))), TextDirection.rtl);

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.text('Sign in'), findsOneWidget);
  });
}
