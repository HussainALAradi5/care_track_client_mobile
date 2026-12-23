import 'package:care_track_client_mobile/enums/care/appointment_status.dart';
import 'package:care_track_client_mobile/enums/care/clinical_session_status.dart';
import 'package:care_track_client_mobile/enums/care/visit_step.dart';
import 'package:care_track_client_mobile/utilities/care/visit_step.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  VisitStep step(AppointmentStatus appointment, {ClinicalSessionStatus? session, bool inRoom = false}) =>
      visitStepOf(appointment: appointment, session: session, inRoom: inRoom);

  test('not arrived: the appointment is confirmed, in the room or not', () {
    expect(step(AppointmentStatus.scheduled), VisitStep.notArrived);
    expect(step(AppointmentStatus.scheduled, inRoom: true), VisitStep.notArrived);
  });

  test('enter the room: the patient is checked in, the doctor is not in the room', () {
    expect(step(AppointmentStatus.checkedIn), VisitStep.enterRoom);
  });

  test('ready: in the room, visit not started', () {
    expect(step(AppointmentStatus.checkedIn, inRoom: true), VisitStep.ready);
  });

  test('in progress: the visit is open, wherever the doctor is and however old the appointment is', () {
    for (final inRoom in [true, false]) {
      for (final appointment in [AppointmentStatus.checkedIn, AppointmentStatus.inProgress]) {
        expect(step(appointment, session: ClinicalSessionStatus.inProgress, inRoom: inRoom), VisitStep.inProgress);
      }
    }
  });

  test('finished: the visit is completed', () {
    for (final appointment in [AppointmentStatus.inProgress, AppointmentStatus.completed]) {
      expect(step(appointment, session: ClinicalSessionStatus.completed, inRoom: true), VisitStep.finished);
    }
  });

  test('a visit that will not take place has no step to act on', () {
    for (final status in [AppointmentStatus.cancelled, AppointmentStatus.noShow, AppointmentStatus.notSeen]) {
      expect(step(status, inRoom: true), VisitStep.closed);
    }
  });
}
