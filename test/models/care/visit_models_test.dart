import 'package:care_track_client_mobile/enums/care/appointment_status.dart';
import 'package:care_track_client_mobile/enums/care/clinical_session_status.dart';
import 'package:care_track_client_mobile/enums/care/family_relative_type.dart';
import 'package:care_track_client_mobile/enums/care/medical_history_status.dart';
import 'package:care_track_client_mobile/enums/care/treatment_category.dart';
import 'package:care_track_client_mobile/enums/workforce/room_coverage_status.dart';
import 'package:care_track_client_mobile/models/care/appointment.dart';
import 'package:care_track_client_mobile/models/care/clinical_session.dart';
import 'package:care_track_client_mobile/models/care/family_history_entry.dart';
import 'package:care_track_client_mobile/models/care/handover_candidate.dart';
import 'package:care_track_client_mobile/models/care/medical_history_entry.dart';
import 'package:care_track_client_mobile/models/care/session_treatment.dart';
import 'package:care_track_client_mobile/models/care/treatment_type.dart';
import 'package:care_track_client_mobile/models/care/visit.dart';
import 'package:care_track_client_mobile/models/workforce/my_room_coverage.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/visit_server.dart';

void main() {
  test('ClinicalSessionDto with its names', () {
    final open = ClinicalSession.fromJson(sessionJson(version: 4));
    expect(open.status, ClinicalSessionStatus.inProgress);
    expect(open.version, 4);
    expect((open.roomName, open.responsibleClinicianName, open.patientName), ('Room 1', 'Dana Doctor', 'Rana Patient'));
    expect(open.startedAt!.toUtc(), DateTime.utc(2026, 11, 5, 9, 5));
    expect((open.completedAt, open.summary), (null, null));

    final done = ClinicalSession.fromJson(sessionJson(status: 'COMPLETED', summary: 'Rest'));
    expect(done.isFinished, isTrue);
    expect(done.summary, 'Rest');
    expect(done.completedAt!.toUtc(), DateTime.utc(2026, 11, 5, 9, 25));
  });

  test('SessionTreatmentDto with its names', () {
    final t = SessionTreatment.fromJson(treatmentJson());
    expect((t.treatmentTypeName, t.performedByName), ('Wound care', 'Dana Doctor'));
    expect((t.description, t.outcome), ('Cleaned the wound', 'Healing well'));
    expect(t.performedAt.toUtc(), DateTime.utc(2026, 11, 5, 9, 10));
  });

  test('MyRoomCoverageDto', () {
    final r = MyRoomCoverage.fromJson(roomJson(status: 'CHECKED_IN', clockedIn: false));
    expect((r.id, r.roomId, r.roomName), ('rc1', 'r1', 'Room 1'));
    expect(r.status, RoomCoverageStatus.checkedIn);
    expect(r.clockedIn, isFalse);
    expect(r.endsAt.toUtc(), DateTime.utc(2026, 11, 5, 12));
  });

  test('HandoverCandidateDto and TreatmentTypeDto', () {
    final c = HandoverCandidate.fromJson({'clinicianId': 'u9', 'name': 'Omar Next'}, inRoom: true);
    expect((c.clinicianId, c.name), ('u9', 'Omar Next'));
    final t = TreatmentType.fromJson(treatmentTypeJson());
    expect((t.name, t.code, t.category, t.durationMinutes), ('Wound care', 'WC', TreatmentCategory.procedure, 20));
  });

  test('history DTOs, with and without their optional fields', () {
    final m = MedicalHistoryEntry.fromJson(medicalJson());
    expect((m.condition, m.status, m.onsetDate), ('Asthma', MedicalHistoryStatus.active, DateTime(2001, 3, 4)));
    expect(MedicalHistoryEntry.fromJson({...medicalJson(), 'onsetDate': null}).onsetDate, isNull);
    final f = FamilyHistoryEntry.fromJson(familyJson());
    expect((f.condition, f.relativeType, f.description), ('Diabetes', FamilyRelativeType.parent, null));
  });

  test('a visit reads its session before its appointment, and does without the appointment', () {
    final appointment = Appointment.fromJson(appointmentJson());
    expect(appointment.patientId, 'p1');
    final waiting = Visit(appointment: appointment);
    expect((waiting.status, waiting.responsibleClinicianId), (AppointmentStatus.checkedIn, 'u2'));
    final taken = Visit(session: ClinicalSession.fromJson(sessionJson(clinicianId: 'u9')));
    expect((taken.status, taken.responsibleClinicianId), (AppointmentStatus.inProgress, 'u9'));
    expect((taken.patientId, taken.patientName), ('p1', 'Rana Patient'));
    final finished = waiting.withSession(ClinicalSession.fromJson(sessionJson(status: 'COMPLETED')));
    expect(finished.status, AppointmentStatus.completed);
  });
}
