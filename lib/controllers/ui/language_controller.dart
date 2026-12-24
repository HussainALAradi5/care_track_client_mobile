import 'dart:async';
import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../config/app_config.dart';
import '../../constants/app_constants.dart';
import '../../enums/ui/app_language.dart';
import '../../l10n/texts.dart';
import '../auth/auth_controller.dart';
import '../core/service_providers.dart';

/// Arabic is switched on in this build.
final arabicOfferedProvider = Provider<bool>((_) => AppConfig.arabic);

/// The language of the app: the account's choice, then the one kept on the phone, then the phone's own language, then
/// English. A choice made before signing in is saved to the account after it.
class LanguageController extends Notifier<AppLanguage> {
  @override
  AppLanguage build() {
    if (!ref.watch(arabicOfferedProvider)) return _use(AppLanguage.english);
    ref.listen(authControllerProvider.select((auth) => auth.value?.userId), (_, userId) {
      if (userId != null) unawaited(_followAccount());
    });
    final kept = AppLanguage.fromWire(ref.read(sharedPreferencesProvider).getString(AppConstants.languageKey));
    final isPhoneArabic = PlatformDispatcher.instance.locale.languageCode == AppLanguage.arabic.code;
    return _use(kept ?? (isPhoneArabic ? AppLanguage.arabic : AppLanguage.english));
  }

  /// Shows the language at once. False when it could not be saved to the account; it stays on this phone then.
  Future<bool> choose(AppLanguage language) async {
    final isSignedIn = ref.read(authControllerProvider).value != null;
    _keep(language);
    if (isSignedIn) return _save(language);
    ref.read(sharedPreferencesProvider).setBool(AppConstants.languageChosenKey, true);
    return true;
  }

  Future<void> _followAccount() async {
    final preferences = ref.read(sharedPreferencesProvider);
    if (preferences.getBool(AppConstants.languageChosenKey) ?? false) {
      if (await _save(state)) await preferences.remove(AppConstants.languageChosenKey);
      return;
    }
    final own = ref.read(authControllerProvider).value?.language;
    if (own != null && own != state) _keep(own);
  }

  Future<bool> _save(AppLanguage language) async {
    try {
      await ref.read(authControllerProvider.notifier).setLanguage(language);
      return true;
    } catch (_) {
      return false;
    }
  }

  void _keep(AppLanguage language) {
    ref.read(sharedPreferencesProvider).setString(AppConstants.languageKey, language.wire);
    state = _use(language);
  }

  /// The words change before anything is drawn again.
  static AppLanguage _use(AppLanguage language) {
    useTexts(Locale(language.code));
    return language;
  }
}

final languageProvider = NotifierProvider<LanguageController, AppLanguage>(LanguageController.new);
