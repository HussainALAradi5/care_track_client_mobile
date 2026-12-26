import 'dart:async';

import 'package:flutter_appauth/flutter_appauth.dart';

import '../../models/identity/person_names.dart';
import '../../config/app_config.dart';
import '../../config/auth_config.dart';
import '../../constants/texts/privacy_texts.dart';
import '../../dtos/auth/auth_tokens.dart';
import '../../interfaces/auth/token_source.dart';
import '../../models/common/user_facing_error.dart';
import '../../utilities/auth/jwt_claims.dart';
import 'token_storage.dart';
import '../../l10n/texts.dart';

/// Sign-in through the external identity provider (authorization code + PKCE in the system browser).
/// The server never sees a password; it only validates the access token's issuer and subject.
class AuthService implements TokenSource {
  AuthService(this._appAuth, this._storage);

  final FlutterAppAuth _appAuth;
  final TokenStorage _storage;
  final _expired = StreamController<void>.broadcast();
  AuthTokens? _tokens;
  Future<AuthTokens?>? _refreshing;

  /// Fires when the session ends without the person signing out (refresh failed or 401).
  Stream<void> get expired => _expired.stream;
  @override
  bool get signedIn => _tokens != null;

  Future<bool> restore() async {
    _tokens = await _storage.read();
    if (_tokens != null && _tokens!.expiresWithin(AuthConfig.refreshMargin)) await _refresh();
    return _tokens != null;
  }

  /// The email the identity provider holds for this sign-in (ID token claim).
  String? get email {
    final idToken = _tokens?.idToken;
    return idToken == null ? null : jwtClaimsOf(idToken)['email'] as String?;
  }

  /// The names the person gave when creating the sign-in; empty when the provider sends none.
  PersonNames get names {
    final idToken = _tokens?.idToken;
    final claims = idToken == null ? const <String, dynamic>{} : jwtClaimsOf(idToken);
    return PersonNames(first: claims['given_name'] as String? ?? '', family: claims['family_name'] as String? ?? '');
  }

  /// False when the person closed the browser without signing in (not an error). [register] opens the provider's
  /// registration page instead of its sign-in page.
  Future<bool> signIn({bool register = false}) async {
    final response = await _authorize(prompt: register ? AuthConfig.registerPrompt : null);
    if (response == null) return false;
    await _save(response, previous: null);
    return true;
  }

  /// Asks for the password again, for something an unlocked phone must not give away; false when the person closed it.
  /// Another account is refused, and the session stays as it was.
  Future<bool> signInAgain() async {
    final before = _subjectOf(_tokens?.idToken);
    final response = await _authorize(prompt: AuthConfig.signInAgainPrompt);
    if (response == null) return false;
    if (before == null || _subjectOf(response.idToken) != before) {
      throw UserFacingError(PrivacyTexts.otherAccount);
    }
    await _save(response, previous: _tokens);
    return true;
  }

  static Object? _subjectOf(String? idToken) => idToken == null ? null : jwtClaimsOf(idToken)['sub'];

  /// Null when the person closed the browser.
  Future<AuthorizationTokenResponse?> _authorize({String? prompt}) async {
    try {
      return await _appAuth.authorizeAndExchangeCode(
        AuthorizationTokenRequest(
          AuthConfig.clientId,
          AuthConfig.redirectUri,
          issuer: AuthConfig.issuer,
          scopes: AuthConfig.scopes,
          // The sign-in pages open in the app's language.
          additionalParameters: {'ui_locales': texts.localeName},
          promptValues: prompt == null ? null : [prompt],
          allowInsecureConnections: AppConfig.allowInsecureConnections,
        ),
      );
    } on FlutterAppAuthUserCancelledException {
      return null;
    }
  }

  Future<void> signOut() async {
    final idToken = _tokens?.idToken;
    _tokens = null;
    await _storage.clear();
    if (idToken == null) return;
    try {
      await _appAuth.endSession(
        EndSessionRequest(
          idTokenHint: idToken,
          postLogoutRedirectUrl: AuthConfig.postLogoutRedirectUri,
          issuer: AuthConfig.issuer,
          allowInsecureConnections: AppConfig.allowInsecureConnections,
        ),
      );
    } catch (_) {
      // Local sign-out already happened; a provider-side failure must not keep the person signed in here.
    }
  }

  @override
  Future<String?> validAccessToken() async {
    final tokens = _tokens;
    if (tokens == null) return null;
    if (!tokens.expiresWithin(AuthConfig.refreshMargin)) return tokens.accessToken;
    return (await _refresh())?.accessToken;
  }

  @override
  Future<void> handleUnauthorized() async {
    if (_tokens == null) return;
    _tokens = null;
    await _storage.clear();
    _expired.add(null);
  }

  /// One refresh at a time; concurrent callers share it.
  Future<AuthTokens?> _refresh() => _refreshing ??= _doRefresh().whenComplete(() => _refreshing = null);

  Future<AuthTokens?> _doRefresh() async {
    final current = _tokens;
    if (current?.refreshToken == null) {
      await handleUnauthorized();
      return null;
    }
    try {
      final response = await _appAuth.token(
        TokenRequest(
          AuthConfig.clientId,
          AuthConfig.redirectUri,
          refreshToken: current!.refreshToken,
          issuer: AuthConfig.issuer,
          scopes: AuthConfig.scopes,
          allowInsecureConnections: AppConfig.allowInsecureConnections,
        ),
      );
      return await _save(response, previous: current);
    } on FlutterAppAuthPlatformException catch (error) {
      // Only the provider saying the refresh token is finished ends the session; anything else can be tried again.
      if (error.platformErrorDetails.error == AuthConfig.invalidGrantError) await handleUnauthorized();
      return null;
    } catch (_) {
      return null;
    }
  }

  Future<AuthTokens> _save(TokenResponse response, {required AuthTokens? previous}) async {
    final tokens = AuthTokens(
      accessToken: response.accessToken!,
      expiresAt: response.accessTokenExpirationDateTime ?? DateTime.now().add(const Duration(minutes: 5)),
      refreshToken: response.refreshToken ?? previous?.refreshToken,
      idToken: response.idToken ?? previous?.idToken,
    );
    _tokens = tokens;
    await _storage.write(tokens);
    return tokens;
  }
}
