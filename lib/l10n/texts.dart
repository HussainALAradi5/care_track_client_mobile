import 'dart:ui';

import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import 'app_localizations.dart';

AppLocalizations _texts = lookupAppLocalizations(const Locale('en'));

/// The words of the app in the current language, for the classes in `constants/texts/`.
AppLocalizations get texts => _texts;

/// Changes the words and the names of days and months everywhere. Digits stay 0-9, so a dose looks the same for
/// everybody. Only `LanguageController` calls it.
void useTexts(Locale locale) {
  final code = locale.languageCode;
  initializeDateFormatting(code);
  DateFormat.useNativeDigitsByDefaultFor(code, false);
  Intl.defaultLocale = code;
  _texts = lookupAppLocalizations(locale);
}
