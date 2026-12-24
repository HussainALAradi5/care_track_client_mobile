import 'package:intl/intl.dart';

import '../../constants/texts/test_texts.dart';
import '../text/isolate.dart';
import '../../models/diagnostics/test_result_value.dart';

final _number = NumberFormat('#,##0.######', 'en');

/// '5.4' or '0.000125': a measured number with the server's six decimals and no needless zeros.
String formatTestNumber(num value) => _number.format(value);

String _withUnit(String amount, String? unit) => isolate(unit == null || unit.isEmpty ? amount : '$amount $unit');

/// '5.4 mmol/L', or a result in words such as 'Negative', which has no unit though the test does.
String measured(TestResultValue value) => switch (value.number) {
  final number? => _withUnit(formatTestNumber(number), value.unit),
  null => isolate(value.text ?? ''),
};

/// 'Range: 3.9 to 5.6 mmol/L', with one limit '3.9 mmol/L or more', without any 'No range'.
String rangeOf(TestResultValue value) {
  String limit(num number) => _withUnit(formatTestNumber(number), value.unit);
  final range = switch ((value.low, value.high)) {
    (null, null) => null,
    (final low?, null) => TestTexts.rangeFrom(limit(low)),
    (null, final high?) => TestTexts.rangeUpTo(limit(high)),
    (final low?, final high?) => TestTexts.rangeBetween(formatTestNumber(low), limit(high)),
  };
  return range == null ? TestTexts.noRange : '${TestTexts.range}: $range';
}
