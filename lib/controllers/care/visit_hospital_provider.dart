import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/permission_codes.dart';
import '../identity/staff_context_controller.dart';

/// The selected Hospital when the person may work on visits there; null signed out, so every visit view resets then.
final visitHospitalIdProvider = Provider<String?>((ref) {
  final hospital = ref.watch(selectedStaffHospitalProvider);
  return hospital != null && hospital.can(PermissionCodes.clinicalHistoryWrite) ? hospital.hospitalId : null;
});
