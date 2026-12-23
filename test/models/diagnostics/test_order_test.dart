import 'package:care_track_client_mobile/enums/diagnostics/test_result_state.dart';
import 'package:care_track_client_mobile/models/diagnostics/test_order.dart';
import 'package:care_track_client_mobile/enums/files/media_status.dart';
import 'package:care_track_client_mobile/models/diagnostics/test_result.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/pictures.dart';
import '../../support/test_order_json.dart';

void main() {
  test('the newest result comes first and the others are earlier versions', () {
    final order = TestOrder.fromJson(
      testOrderJson(
        status: 'RESULTED',
        resultState: 'CORRECTING',
        results: [testResultJson(version: 2, isUrgent: true), testResultJson()],
      ),
    );
    expect(order.latest?.version, 2);
    expect(order.latest?.isUrgent, isTrue);
    expect([for (final r in order.earlier) r.version], [1]);
    expect(order.needsReview, isTrue);
  });

  test('files keep their order, and an answer without them has none', () {
    final result = testResultJson(
      files: [
        testFileJson('f2'),
        testFileJson('f1', contentType: 'application/pdf'),
      ],
    );
    expect([for (final f in TestResult.fromJson(result).files) f.id], ['f2', 'f1']);
    expect(TestResult.fromJson(result).files.first.status, MediaStatus.available);
    expect(TestResult.fromJson(result..remove('files')).files, isEmpty);
  });

  test("the patient's copy, with everything for staff empty, reads well", () {
    final json = myTestJson(
      status: 'RESULTED',
      resultState: 'REVIEWED',
      results: [testResultJson(isUrgent: null, values: const [], findings: 'Clear', conclusion: 'No change')],
    )..['patientDateOfBirth'] = null;
    final order = TestOrder.fromJson(json);
    expect(order.resultState, TestResultState.reviewed);
    expect(order.needsReview, isFalse);
    expect(order.priority, isNull);
    expect(order.question, isNull);
    expect(order.latest?.isUrgent, isFalse);
    expect(order.latest?.findings, 'Clear');
  });
}
