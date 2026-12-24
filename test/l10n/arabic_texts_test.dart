import 'dart:convert';
import 'dart:io';

import 'package:care_track_client_mobile/l10n/app_localizations_ar.dart';
import 'package:care_track_client_mobile/utilities/text/digits.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, String> read(String language) => {
  for (final MapEntry(:key, :value)
      in (jsonDecode(File('lib/l10n/app_$language.arb').readAsStringSync()) as Map<String, dynamic>).entries)
    if (!key.startsWith('@')) key: value as String,
};

Set<String> placeholders(String text) => {
  for (final found in RegExp(r'\{(\w+)[},]').allMatches(text))
    if (!RegExp(r'^\d').hasMatch(found[1]!)) found[1]!,
};

void main() {
  final english = read('en');
  final arabic = read('ar');

  test('every text is in Arabic', () {
    expect(english.keys.toSet().difference(arabic.keys.toSet()), isEmpty);
    expect(arabic.keys.toSet().difference(english.keys.toSet()), isEmpty);
  });

  test('every Arabic text has the same values in it, and the digits 0-9', () {
    for (final MapEntry(:key, :value) in arabic.entries) {
      expect(placeholders(value), containsAll(placeholders(english[key]!)), reason: key);
      expect(value, isNot(matches(RegExp('[\u0660-\u0669]'))), reason: key);
    }
  });

  test('Arabic counts have their own forms', () {
    final texts = AppLocalizationsAr();
    expect(
      [
        for (final days in [1, 2, 3, 11, 100]) texts.leaveDays(days),
      ],
      ['يوم واحد', 'يومان', '3 أيام', '11 يومًا', '100 يوم'],
    );
  });

  test('digits typed on an Arabic or Persian keyboard become 0-9', () {
    expect(latinDigits('+٩٧٣ ۳۳۰'), '+973 330');
    expect(latinDigits('٢٫٥'), '2.5');
    expect(latinDigits('أحمد'), 'أحمد');
  });
}
