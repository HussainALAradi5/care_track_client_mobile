import 'package:care_track_client_mobile/constants/permission_codes.dart';
import 'package:care_track_client_mobile/constants/texts/common_texts.dart';
import 'package:care_track_client_mobile/enums/identity/user_type.dart';
import 'package:care_track_client_mobile/enums/notifications/notification_link_type.dart';
import 'package:care_track_client_mobile/models/diagnostics/test_order.dart';
import 'package:care_track_client_mobile/models/diagnostics/test_result_value.dart';
import 'package:care_track_client_mobile/models/identity/session_user.dart';
import 'package:care_track_client_mobile/utilities/diagnostics/test_actions.dart';
import 'package:care_track_client_mobile/utilities/diagnostics/test_value_format.dart';
import 'package:care_track_client_mobile/utilities/notifications/notification_route.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/api_harness.dart';
import '../../support/test_order_json.dart';

void main() {
  test('numbers keep six decimals without needless zeros', () {
    expect(
      [
        for (final n in [5, 5.4, 0.000125, 1250.5]) formatTestNumber(n),
      ],
      ['5', '5.4', '0.000125', '1,250.5'],
    );
  });

  test('a range has two limits, one or none', () {
    String range(num? low, num? high) =>
        rangeOf(TestResultValue.fromJson(resultValueJson(low: low, high: high, unit: 'g')));
    expect(range(1, 2.5), 'Range: 1 to 2.5 g');
    expect(range(1, null), 'Range: 1 g or more');
    expect(range(null, 2.5), 'Range: 2.5 g or less');
    expect(range(null, null), 'No range');
  });

  test('a result in words has no unit, though the server sends the one of the test', () {
    String shown(num? number, String? text) =>
        measured(TestResultValue.fromJson(resultValueJson(number: number, text: text)));
    expect(shown(5.4, null), '5.4 mmol/L');
    expect(shown(null, 'Negative'), 'Negative');
  });

  test('only a doctor with the permission reviews, and only the one who ordered cancels a waiting test', () {
    final hospital = staffHospital({PermissionCodes.testOrder});
    final plain = staffHospital(const {});
    const nurse = SessionUser(userId: 'u3', name: 'Nora', userType: UserType.nurse, username: 'nora');
    const other = SessionUser(userId: 'u9', name: 'Omar', userType: UserType.doctor, username: 'omar');
    final waiting = TestOrder.fromJson(waitingTestJson());
    expect(canReviewTest(waiting, hospital: hospital, user: other), isTrue);
    expect(canReviewTest(waiting, hospital: hospital, user: nurse), isFalse);
    expect(canReviewTest(waiting, hospital: plain, user: other), isFalse);
    const tested = SessionUser(userId: 'p1', name: 'Rana', userType: UserType.doctor, username: 'rana');
    expect(
      canReviewTest(waiting, hospital: hospital, user: tested),
      isFalse,
      reason: 'it is their own result',
    );
    expect(canReviewTest(TestOrder.fromJson(reviewedTestJson()), hospital: hospital, user: other), isFalse);

    final ordered = TestOrder.fromJson(testOrderJson());
    expect(canCancelTest(ordered, hospital: hospital, user: doctor, responsibleId: doctor.userId), isTrue);
    expect(canCancelTest(ordered, hospital: hospital, user: other, responsibleId: doctor.userId), isFalse);
    expect(canCancelTest(ordered, hospital: plain, user: doctor, responsibleId: doctor.userId), isFalse);
    // The other doctor took the visit over; who ordered it may still take it back.
    for (final user in [doctor, other]) {
      expect(canCancelTest(ordered, hospital: hospital, user: user, responsibleId: other.userId), isTrue);
    }
    final started = TestOrder.fromJson(testOrderJson(status: 'STARTED'));
    expect(canCancelTest(started, hospital: hospital, user: doctor, responsibleId: doctor.userId), isFalse);
  });

  test("test links open the doctor's test and the patient's result, on either side of the app", () {
    for (final staff in [true, false]) {
      expect(notificationRoute(NotificationLinkType.testOrder, staff: staff, linkId: 'to1'), '/staff/results/to1');
      expect(notificationRoute(NotificationLinkType.testResult, staff: staff, linkId: 'to1'), '/results/to1');
    }
    expect(NotificationLinkType.fromWire('TEST_ORDER'), NotificationLinkType.testOrder);
    expect(NotificationLinkType.fromWire('TEST_RESULT'), NotificationLinkType.testResult);
  });

  test('every refusal of a test has words of its own', () {
    for (final code in [
      'TEST_ORDER_DUPLICATE',
      'TEST_ORDER_NOT_FOUND',
      'TEST_ORDER_STATE_INVALID',
      'TEST_RESULT_REVIEWED',
      'TEST_TYPE_INACTIVE',
      'TEST_TYPE_NOT_FOUND',
    ]) {
      expect(CommonTexts.errorCodes, contains(code));
    }
  });
}
