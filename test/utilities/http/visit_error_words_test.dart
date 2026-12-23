import 'package:care_track_client_mobile/constants/texts/common_texts.dart';
import 'package:flutter_test/flutter_test.dart';

/// The words of server/errors/care/visit-errors.md. SESSION_NOT_FOUND is not shown, and APPOINTMENT_STATE_INVALID
/// has its visit words where a visit is started, because cancelling an appointment answers the same code.
const _words = {
  'STAFF_CLOCK_IN_REQUIRED': 'Clock in to your shift first.',
  'COVERAGE_WINDOW_CLOSED': 'This room is not yours at this time.',
  'ROOM_OCCUPIED_BY_STAFF': 'Another clinician is still in this room.',
  'COVERAGE_STATE_INVALID': 'This room has already been checked in or out.',
  'ROOM_INACTIVE': 'This room is not in use.',
  'ROOM_COVERAGE_REQUIRED': 'Check in to your room first.',
  'ROOM_OCCUPIED_BY_PATIENT': 'Finish the visit already open in this room first.',
  'SESSION_START_WINDOW_CLOSED': "This visit can't be started now.",
  'SESSION_ALREADY_EXISTS': 'This visit has already started.',
  'SESSION_STATE_INVALID': 'This visit is already finished.',
  'SESSION_HANDOVER_REQUIRED': 'Finish the visit or hand it over before leaving the room.',
  'SUCCESSOR_ROOM_COVERAGE_REQUIRED': 'The other doctor has to check in to this room first.',
  'TREATMENT_TYPE_INACTIVE': 'This treatment is no longer offered.',
  'VERSION_CONFLICT': 'This changed meanwhile. The latest version is now shown.',
};

void main() {
  test('every visit refusal has the words of the contract', () {
    for (final MapEntry(key: code, value: words) in _words.entries) {
      expect(CommonTexts.errorCodes[code], words, reason: code);
    }
  });
}
