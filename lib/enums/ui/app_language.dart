/// The languages of the app (server enum Language), each by its own name.
enum AppLanguage {
  english('EN', 'en', 'English'),
  arabic('AR', 'ar', 'العربية');

  const AppLanguage(this.wire, this.code, this.ownName);

  final String wire;
  final String code;
  final String ownName;

  AppLanguage get other => this == arabic ? english : arabic;

  /// Null when none was chosen, or for a language this version does not have.
  static AppLanguage? fromWire(String? value) {
    for (final language in values) {
      if (language.wire == value) return language;
    }
    return null;
  }
}
