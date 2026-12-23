import 'package:care_track_client_mobile/dtos/care/close_allergy_request.dart';
import 'package:care_track_client_mobile/dtos/care/create_allergy_request.dart';
import 'package:care_track_client_mobile/enums/care/allergy_kind.dart';
import 'package:care_track_client_mobile/enums/care/allergy_severity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('CreateAllergyRequest names exactly one thing, whatever else was typed', () {
    for (final (kind, field, value) in [
      (AllergyKind.ingredient, 'ingredientId', 'x1'),
      (AllergyKind.group, 'groupId', 'x1'),
      (AllergyKind.written, 'writtenName', 'Latex'),
    ]) {
      final request = CreateAllergyRequest(
        kind: kind,
        subjectId: 'x1',
        writtenName: ' Latex ',
        reaction: ' ',
        severity: AllergySeverity.unknown,
      );
      expect(request.toJson(), {
        'ingredientId': null,
        'groupId': null,
        'writtenName': null,
        'reaction': null,
        'severity': 'UNKNOWN',
        field: value,
      });
    }
  });

  test('CloseAllergyRequest sends a trimmed reason', () {
    expect(const CloseAllergyRequest(reason: ' Wrong ').toJson(), {'reason': 'Wrong'});
  });
}
