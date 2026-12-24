import 'package:care_track_client_mobile/config/endpoints.dart';
import 'package:care_track_client_mobile/utilities/guardians/acting_path.dart';
import 'package:care_track_client_mobile/utilities/guardians/age.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('ages are full years, and months in the first two years', () {
    final born = DateTime(2020, 5, 10);
    expect(ageOn(born, DateTime(2027, 5, 9)), 6);
    expect(ageOn(born, DateTime(2027, 5, 10)), 7);
    expect(ageText(born, DateTime(2027, 5, 10)), '7 years');
    expect(ageText(born, DateTime(2020, 6, 10)), '1 month');
    expect(ageText(born, DateTime(2022, 5, 9)), '23 months');
    expect(ageText(born, DateTime(2020, 5, 1)), '0 months');
  });

  test('every call says the child unless it is about the account', () {
    for (final path in [
      Endpoints.me,
      Endpoints.myChildren,
      Endpoints.publicHospitals,
      Endpoints.notificationsUnreadCount,
      Endpoints.privacyNoticesDue,
      Endpoints.chatMessages('c1'),
    ]) {
      expect(isForPatient(path, 'GET'), isFalse, reason: path);
    }
    for (final path in [
      Endpoints.myHospitals,
      Endpoints.myNextOfKin,
      Endpoints.myPrivacyRequests,
      Endpoints.privacyCopy('h1'),
      Endpoints.chatHospitals,
      Endpoints.chatContacts('h1'),
      Endpoints.myTestFile('o1', 'f1'),
    ]) {
      expect(isForPatient(path, 'GET'), isTrue, reason: path);
    }
    expect(isForPatient(Endpoints.chatConversations, 'GET'), isFalse);
    expect(isForPatient(Endpoints.chatConversations, 'POST'), isTrue);
  });
}
