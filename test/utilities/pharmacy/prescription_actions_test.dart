import 'package:care_track_client_mobile/models/care/clinical_session.dart';
import 'package:care_track_client_mobile/models/care/visit.dart';
import 'package:care_track_client_mobile/models/pharmacy/prescription.dart';
import 'package:care_track_client_mobile/utilities/care/visit_actions.dart';
import 'package:care_track_client_mobile/utilities/pharmacy/prescription_actions.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/api_harness.dart';
import '../../support/prescription_json.dart';
import '../../support/visit_server.dart';

void main() {
  final hospital = staffHospital(prescriberPermissions);

  bool prescribes(String status, {String userId = 'u2', Set<String> permissions = prescriberPermissions}) =>
      visitActionsOf(
        Visit(session: ClinicalSession.fromJson(sessionJson(status: status))),
        hospital: staffHospital(permissions),
        userId: userId,
      ).prescribe;

  test('only the responsible doctor of a finished visit prescribes', () {
    expect(prescribes('COMPLETED'), isTrue);
    expect(prescribes('IN_PROGRESS'), isFalse);
    expect(prescribes('COMPLETED', userId: 'u9'), isFalse);
    expect(prescribes('COMPLETED', permissions: doctorPermissions), isFalse);
  });

  test('only the prescriber cancels, and only while nothing was given', () {
    bool cancels(String status, {String userId = 'u2'}) => canCancelPrescription(
      Prescription.fromJson(prescriptionJson(status: status)),
      hospital: hospital,
      userId: userId,
    );
    expect(cancels('ISSUED'), isTrue);
    expect(cancels('ISSUED', userId: 'u9'), isFalse);
    for (final status in ['PARTIALLY_COLLECTED', 'COLLECTED', 'CANCELLED']) {
      expect(cancels(status), isFalse, reason: status);
    }
  });
}
