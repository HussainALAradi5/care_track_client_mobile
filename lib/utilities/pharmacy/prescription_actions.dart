import '../../constants/permission_codes.dart';
import '../../enums/pharmacy/prescription_status.dart';
import '../../models/identity/staff_hospital.dart';
import '../../models/pharmacy/prescription.dart';

/// Only the doctor who prescribed takes it back, and only until the first medicine is given.
bool canCancelPrescription(Prescription prescription, {required StaffHospital? hospital, required String? userId}) =>
    prescription.status == PrescriptionStatus.issued &&
    prescription.prescriberId == userId &&
    (hospital?.can(PermissionCodes.prescriptionIssue) ?? false);
