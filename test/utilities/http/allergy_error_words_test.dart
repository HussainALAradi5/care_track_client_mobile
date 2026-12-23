import 'package:care_track_client_mobile/constants/texts/common_texts.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('every allergy refusal has words of its own', () {
    for (final code in [
      'PRESCRIPTION_ALLERGY',
      'ALLERGY_EXISTS',
      'ALLERGY_ACTIVE',
      'ALLERGY_CLOSED',
      'ALLERGY_LIMIT_REACHED',
      'ALLERGY_NOT_FOUND',
      'ALLERGY_INVALID',
      'INGREDIENT_NOT_FOUND',
    ]) {
      expect(CommonTexts.errorCodes, contains(code));
    }
  });
}
