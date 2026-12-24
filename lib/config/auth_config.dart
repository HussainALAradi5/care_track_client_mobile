import 'app_config.dart';

/// OpenID Connect (authorization code + PKCE) settings; the scheme is registered in the Android and iOS projects.
class AuthConfig {
  const AuthConfig._();

  static const redirectScheme = 'com.caretrack.mobile';
  static const redirectUri = '$redirectScheme:/oauthredirect';
  static const postLogoutRedirectUri = '$redirectScheme:/signed-out';
  static const scopes = ['openid', 'profile', 'email', 'offline_access'];
  static const issuer = AppConfig.authIssuer;
  static const clientId = AppConfig.authClientId;

  /// OIDC `prompt` value that opens the registration page instead of sign-in.
  static const registerPrompt = 'create';

  /// OIDC `prompt` value that asks for the password again, also while signed in.
  static const signInAgainPrompt = 'login';

  /// The identity provider's own account page, where people change their password, email or phone number.
  static const accountConsoleUrl = '$issuer/account';

  /// Refresh this long before the access token expires.
  static const refreshMargin = Duration(seconds: 30);

  /// The OAuth error for a refresh token that is expired or revoked.
  static const invalidGrantError = 'invalid_grant';
}
