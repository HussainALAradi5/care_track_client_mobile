import 'package:care_track_client_mobile/constants/texts/notification_texts.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('every kind of notification has a name and a sentence', () {
    const unknown = 'unknown';
    for (final type in NotificationTexts.typeLabels.keys) {
      expect(NotificationTexts.sentence(type, unknown), isNot(unknown), reason: type);
    }
    // The kinds the server sends that were once missing a name.
    for (final type in ['GUARDIANSHIP_ASKED', 'GUARDIANSHIP_DECIDED', 'GUARDIANSHIP_ENDED', 'CHILD_GROWS_UP']) {
      expect(NotificationTexts.typeLabels, contains(type));
    }
  });
}
