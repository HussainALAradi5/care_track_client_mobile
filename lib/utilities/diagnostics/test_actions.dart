import '../../constants/permission_codes.dart';
import '../../enums/diagnostics/test_order_status.dart';
import '../../enums/identity/user_type.dart';
import '../../models/diagnostics/test_order.dart';
import '../../models/identity/session_user.dart';
import '../../models/identity/staff_hospital.dart';

bool _orders(StaffHospital? hospital) => hospital?.can(PermissionCodes.testOrder) ?? false;

/// The doctor who ordered it, or who took the visit over, takes it back, and only before anyone starts it.
bool canCancelTest(
  TestOrder order, {
  required StaffHospital? hospital,
  required SessionUser? user,
  required String responsibleId,
}) =>
    order.status == TestOrderStatus.ordered &&
    [order.orderedById, responsibleId].contains(user?.userId) &&
    _orders(hospital);

/// Any doctor of the care team who may order tests, but never their own result; a nurse only reads.
bool canReviewTest(TestOrder order, {required StaffHospital? hospital, required SessionUser? user}) =>
    order.needsReview && user?.userType == UserType.doctor && user?.userId != order.patientId && _orders(hospital);
