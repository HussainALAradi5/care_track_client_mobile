import '../../constants/permission_codes.dart';
import '../../models/care/visit.dart';
import '../../models/care/visit_actions.dart';
import '../../models/identity/staff_hospital.dart';

/// Only the doctor responsible for the visit acts on it, and only with the permission of each action.
VisitActions visitActionsOf(Visit visit, {required StaffHospital? hospital, required String? userId}) {
  final mine = hospital != null && userId == visit.responsibleClinicianId;
  final open = mine && (visit.session?.isOpen ?? false);
  return VisitActions(
    start: mine && visit.session == null && hospital.can(PermissionCodes.sessionStart),
    recordTreatment: open && hospital.can(PermissionCodes.sessionTreatmentRecord),
    handOver: open && hospital.can(PermissionCodes.sessionHandover),
    finish: open && hospital.can(PermissionCodes.sessionComplete),
    orderTests: (open || (mine && (visit.session?.isFinished ?? false))) && hospital.can(PermissionCodes.testOrder),
    prescribe: mine && (visit.session?.isFinished ?? false) && hospital.can(PermissionCodes.prescriptionIssue),
  );
}
