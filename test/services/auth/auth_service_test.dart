import 'dart:convert';

import 'package:care_track_client_mobile/dtos/auth/auth_tokens.dart';
import 'package:care_track_client_mobile/models/common/user_facing_error.dart';
import 'package:care_track_client_mobile/services/auth/auth_service.dart';
import 'package:care_track_client_mobile/services/auth/token_storage.dart';
import 'package:flutter/services.dart';
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

class ThrowingAppAuth extends FlutterAppAuth {
  ThrowingAppAuth(this.error);

  final Object error;

  @override
  Future<TokenResponse> token(TokenRequest request) => throw error;
}

FlutterAppAuthPlatformException refused(String code) => FlutterAppAuthPlatformException(
  code: 'token_failed',
  platformErrorDetails: FlutterAppAuthPlatformErrorDetails(error: code),
);

Future<AuthService> signedInWithExpiredToken(Object refreshError) async {
  FlutterSecureStorage.setMockInitialValues({});
  final storage = TokenStorage(const FlutterSecureStorage());
  await storage.write(
    AuthTokens(accessToken: 'old', expiresAt: DateTime(2020), refreshToken: 'refresh', idToken: 'id'),
  );
  return AuthService(ThrowingAppAuth(refreshError), storage);
}

/// An ID token of [subject]; nothing here checks its signature.
String idTokenOf(String subject) => 'x.${base64Url.encode(utf8.encode(jsonEncode({'sub': subject})))}.x';

class AnsweringAppAuth extends FlutterAppAuth {
  AnsweringAppAuth(this.subject);

  final String subject;
  AuthorizationTokenRequest? asked;

  @override
  Future<AuthorizationTokenResponse> authorizeAndExchangeCode(AuthorizationTokenRequest request) async {
    asked = request;
    final soon = DateTime.now().add(const Duration(minutes: 5));
    return AuthorizationTokenResponse('new', 'refresh', soon, idTokenOf(subject), 'Bearer', null, null, null);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('a refresh that cannot reach the provider keeps the session', () async {
    final service = await signedInWithExpiredToken(PlatformException(code: 'token_failed', message: 'offline'));
    await service.restore();

    expect(await service.validAccessToken(), isNull);
    expect(service.signedIn, isTrue);
  });

  test('an unrelated refresh failure from the provider keeps the session', () async {
    final service = await signedInWithExpiredToken(refused('temporarily_unavailable'));
    await service.restore();

    expect(await service.validAccessToken(), isNull);
    expect(service.signedIn, isTrue);
  });

  test('an invalid grant ends the session and says so', () async {
    final service = await signedInWithExpiredToken(refused('invalid_grant'));
    final expired = expectLater(service.expired, emits(null));

    await service.restore();

    expect(service.signedIn, isFalse);
    await expired;
  });

  for (final (subject, isSame) in [('me', true), ('somebody else', false)]) {
    test('signing in again ${isSame ? 'renews my session' : 'as another account is refused'}', () async {
      FlutterSecureStorage.setMockInitialValues({});
      final storage = TokenStorage(const FlutterSecureStorage());
      final later = DateTime.now().add(const Duration(minutes: 5));
      await storage.write(AuthTokens(accessToken: 'old', expiresAt: later, idToken: idTokenOf('me')));
      final appAuth = AnsweringAppAuth(subject);
      final service = AuthService(appAuth, storage);
      await service.restore();

      if (isSame) {
        expect(await service.signInAgain(), isTrue);
      } else {
        await expectLater(service.signInAgain(), throwsA(isA<UserFacingError>()));
      }
      expect(appAuth.asked!.promptValues, ['login']);
      expect(await service.validAccessToken(), isSame ? 'new' : 'old');
    });
  }
}
