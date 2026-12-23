import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/permission_codes.dart';
import '../../constants/texts/test_texts.dart';
import '../../controllers/diagnostics/test_order_controller.dart';
import '../../controllers/identity/staff_context_controller.dart';
import '../../widgets/common/feedback/app_snack.dart';
import '../../widgets/diagnostics/staff_test.dart';
import '../../widgets/layout/staff_page.dart';

/// One test of a patient, for its doctor: the result to review, or why it could not be done.
class TestOrderScreen extends ConsumerWidget {
  const TestOrderScreen({super.key, required this.orderId});

  final String orderId;

  /// What is shown stays when loading again fails.
  Future<void> _refresh(BuildContext context, WidgetRef ref) async {
    final hospitalId = ref.read(selectedStaffHospitalProvider)?.hospitalId;
    if (hospitalId == null) return;
    final provider = testOrderProvider((hospitalId: hospitalId, orderId: orderId));
    try {
      ref.invalidate(provider);
      await ref.read(provider.future);
    } catch (error) {
      if (context.mounted) AppSnack.error(context, error);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => StaffPage(
    title: TestTexts.one,
    permission: PermissionCodes.testOrder,
    onRefresh: () => _refresh(context, ref),
    children: [
      if (ref.watch(selectedStaffHospitalProvider) case final hospital?)
        // Its own element at each Hospital, so nothing of the last one is animated or kept.
        StaffTest(key: ValueKey(hospital.hospitalId), test: (hospitalId: hospital.hospitalId, orderId: orderId)),
    ],
  );
}
