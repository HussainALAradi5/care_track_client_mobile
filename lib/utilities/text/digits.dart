import 'package:flutter/services.dart';

final _typed = RegExp('[\u0660-\u0669\u06F0-\u06F9\u066B]');
const _zeroBits = 0xf;

/// "٣٣٠" as "330", also from a Persian keyboard; everything else stays as it is.
String latinDigits(String text) =>
    text.replaceAllMapped(_typed, (sign) => sign[0] == '\u066B' ? '.' : '${sign[0]!.codeUnitAt(0) & _zeroBits}');

/// Lets people type ٠١٢٣ in a number field: the field gets 0123.
class LatinDigitsFormatter extends TextInputFormatter {
  const LatinDigitsFormatter();

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) =>
      newValue.copyWith(text: latinDigits(newValue.text));
}
