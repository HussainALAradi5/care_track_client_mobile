import 'package:care_track_client_mobile/dtos/diagnostics/cancel_test_request.dart';
import 'package:care_track_client_mobile/dtos/diagnostics/review_result_request.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('reasons and notes are trimmed, and an empty note is left out', () {
    expect(const CancelTestRequest(reason: ' Done ').toJson(), {'reason': 'Done'});
    expect(const ReviewResultRequest(version: 2, note: ' Rest ').toJson(), {'version': 2, 'note': 'Rest'});
    expect(const ReviewResultRequest(version: 2, note: '  ').toJson(), {'version': 2});
  });
}
