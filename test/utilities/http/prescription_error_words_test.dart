import 'package:care_track_client_mobile/constants/texts/common_texts.dart';
import 'package:care_track_client_mobile/constants/texts/prescription_texts.dart';
import 'package:flutter_test/flutter_test.dart';

/// The words of server/errors/pharmacy/pharmacy-errors.md that prescribing and cancelling can meet.
const _words = {
  'SESSION_NOT_COMPLETED': 'Finish the visit before prescribing.',
  'VERSION_CONFLICT': 'This changed meanwhile. The latest version is now shown.',
  'PRESCRIPTION_DUPLICATE_MEDICINE': 'This medicine is already on the prescription.',
  'MEDICINE_NOT_AUTHORIZED_AT_HOSPITAL': "This medicine can't be prescribed at this hospital.",
  'PRESCRIPTION_STATE_INVALID': "This prescription can't be changed any more.",
  'LICENCE_REQUIRED': 'Semi-controlled medicines need a valid licence that allows them. Ask HR.',
  'MEDICINE_CONTROLLED': "Only possible on the Ministry of Health's own form.",
  'PICKUP_ALREADY_ATTENDED': 'This patient is being served at a pharmacy now.',
};

void main() {
  test('every prescription refusal has the words of the contract', () {
    for (final MapEntry(key: code, value: words) in _words.entries) {
      expect(CommonTexts.errorCodes[code], words, reason: code);
    }
  });

  test('IDEMPOTENCY_CONFLICT has pharmacy words of its own, and keeps the booking ones elsewhere', () {
    expect(PrescriptionTexts.alreadySaved, 'This was already saved. Check the list.');
    expect(CommonTexts.errorCodes['IDEMPOTENCY_CONFLICT'], 'This request was already decided by someone else.');
  });
}
