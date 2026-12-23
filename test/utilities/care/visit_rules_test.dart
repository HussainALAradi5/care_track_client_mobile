import 'package:care_track_client_mobile/constants/permission_codes.dart';
import 'package:care_track_client_mobile/models/care/appointment.dart';
import 'package:care_track_client_mobile/models/care/clinical_session.dart';
import 'package:care_track_client_mobile/models/care/visit.dart';
import 'package:care_track_client_mobile/models/workforce/my_room_coverage.dart';
import 'package:care_track_client_mobile/utilities/care/visit_actions.dart';
import 'package:care_track_client_mobile/utilities/care/visit_room.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/api_harness.dart';
import '../../support/visit_server.dart';

void main() {
  MyRoomCoverage room(String status) => MyRoomCoverage.fromJson(roomJson(status: status));
  final afterItsTime = DateTime.utc(2026, 11, 5, 12);

  test('the current room is one checked in to whose planned time still runs', () {
    expect(currentRoom([room('CHECKED_IN')], visitNow)?.id, 'rc1');
    expect(currentRoom([room('CHECKED_IN')], afterItsTime), isNull);
    expect(currentRoom([room('PLANNED'), room('CHECKED_OUT')], visitNow), isNull);
  });

  test('the next room is a planned one whose time has not ended', () {
    expect(nextRoom([room('CHECKED_OUT'), room('PLANNED')], visitNow)?.id, 'rc1');
    expect(nextRoom([room('PLANNED')], afterItsTime), isNull);
    expect(nextRoom([room('CHECKED_IN')], visitNow), isNull);
  });

  final waiting = Visit(appointment: Appointment.fromJson(appointmentJson()));
  final open = Visit(session: ClinicalSession.fromJson(sessionJson()));

  test('only the responsible doctor acts, each action where the visit allows it', () {
    final hospital = staffHospital(doctorPermissions);
    final before = visitActionsOf(waiting, hospital: hospital, userId: 'u2');
    expect((before.start, before.finish, before.recordTreatment, before.handOver), (true, false, false, false));
    final during = visitActionsOf(open, hospital: hospital, userId: 'u2');
    expect((during.start, during.finish, during.recordTreatment, during.handOver), (false, true, true, true));
    for (final visit in [waiting, open]) {
      final other = visitActionsOf(visit, hospital: hospital, userId: 'u9');
      expect(other.start || other.finish || other.recordTreatment || other.handOver, isFalse);
    }
  });

  test('a nurse responsible for a visit still lacks the doctor permissions', () {
    final nurse = visitActionsOf(
      waiting,
      hospital: staffHospital({PermissionCodes.clinicalHistoryWrite}),
      userId: 'u2',
    );
    expect(nurse.start, isFalse);
  });
}
