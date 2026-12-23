import 'package:care_track_client_mobile/utilities/pharmacy/amount_format.dart';
import 'package:care_track_client_mobile/validations/pharmacy/prescription_amounts.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('days are whole numbers from 1 to 365', () {
    expect(
      [
        for (final t in ['1', ' 14 ', '365']) parseDays(t),
      ],
      [1, 14, 365],
    );
    for (final text in ['', '0', '366', '1.5', '-1', 'five', '1000']) {
      expect(parseDays(text), isNull, reason: text);
    }
  });

  test('an amount is above zero with at most three decimals', () {
    expect(
      [
        for (final t in ['10', '0.001', '2.125', '2,5', '999999999.999']) parseAmount(t),
      ],
      [10, 0.001, 2.125, 2.5, 999999999.999],
    );
    for (final text in ['', '0', '0.000', '1.2345', '-1', '.5', '5.', 'ten', '1234567890']) {
      expect(parseAmount(text), isNull, reason: text);
    }
  });

  test('a comma that could mean thousands is refused, never read as a decimal', () {
    expect(parseAmount('1,000'), isNull);
    expect(parseAmount('1,000.5'), isNull);
  });

  test('amounts show without needless zeros', () {
    expect(
      [formatAmount(10.0), formatAmount(2.5), formatAmount(0.125), formatAmount(1250)],
      ['10', '2.5', '0.125', '1,250'],
    );
  });
}
