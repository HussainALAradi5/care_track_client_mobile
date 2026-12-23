import '../../enums/care/appointment_status.dart';
import '../../enums/care/clinical_session_status.dart';
import '../../enums/care/visit_step.dart';

/// The step a visit is at (the Steps table of the visit page). A session decides before the appointment, which may
/// have been read a moment earlier.
VisitStep visitStepOf({
  required AppointmentStatus appointment,
  required ClinicalSessionStatus? session,
  required bool inRoom,
}) => switch ((session, appointment)) {
  (ClinicalSessionStatus.inProgress, _) => VisitStep.inProgress,
  (ClinicalSessionStatus.completed, _) => VisitStep.finished,
  (_, AppointmentStatus.scheduled) => VisitStep.notArrived,
  (_, AppointmentStatus.checkedIn) => inRoom ? VisitStep.ready : VisitStep.enterRoom,
  _ => VisitStep.closed,
};
