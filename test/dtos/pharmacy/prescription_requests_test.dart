import 'package:care_track_client_mobile/dtos/pharmacy/cancel_prescription_request.dart';
import 'package:care_track_client_mobile/dtos/pharmacy/create_prescription_request.dart';
import 'package:care_track_client_mobile/dtos/pharmacy/prescription_item_request.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('CreatePrescriptionRequest sends the version and trimmed instructions', () {
    const request = CreatePrescriptionRequest(
      expectedSessionVersion: 4,
      items: [
        PrescriptionItemRequest(
          medicineId: 'med1',
          dose: ' 1 tablet ',
          route: 'By mouth ',
          frequency: ' Twice a day',
          durationDays: 5,
          quantity: 2.125,
        ),
      ],
    );
    expect(request.toJson(), {
      'expectedSessionVersion': 4,
      'items': [
        {
          'medicineId': 'med1',
          'dose': '1 tablet',
          'route': 'By mouth',
          'frequency': 'Twice a day',
          'durationDays': 5,
          'quantity': 2.125,
        },
      ],
    });
  });

  test('CancelPrescriptionRequest sends a trimmed reason', () {
    expect(const CancelPrescriptionRequest(reason: ' Wrong dose ').toJson(), {'reason': 'Wrong dose'});
  });
}
