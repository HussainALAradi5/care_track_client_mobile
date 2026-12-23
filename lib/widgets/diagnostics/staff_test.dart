import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_spacing.dart';
import '../../constants/texts/test_texts.dart';
import '../../controllers/auth/auth_controller.dart';
import '../../controllers/diagnostics/test_order_controller.dart';
import '../../controllers/identity/staff_context_controller.dart';
import '../../models/diagnostics/test_order.dart';
import '../../utilities/diagnostics/test_actions.dart';
import '../../utilities/time/dates.dart';
import '../common/feedback/async_body.dart';
import 'review_result_sheet.dart';
import 'test_order_card.dart';

/// One test with whose it is, and its review for a doctor who may do it.
class StaffTest extends ConsumerWidget {
  const StaffTest({super.key, required this.test});

  final TestOrderKey test;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hospital = ref.watch(selectedStaffHospitalProvider);
    final user = ref.watch(authControllerProvider).value;
    final theme = Theme.of(context);
    return AsyncBody<TestOrder>(
      value: ref.watch(testOrderProvider(test)),
      onRetry: () => ref.invalidate(testOrderProvider(test)),
      data: (order) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(order.patientName, style: theme.textTheme.titleMedium),
          Text(switch (order.patientDateOfBirth) {
            final born? => TestTexts.born(calendarDay(born)),
            null => TestTexts.bornUnknown,
          }),
          const SizedBox(height: AppSpacing.medium),
          TestOrderCard(
            order: order,
            onReview: canReviewTest(order, hospital: hospital, user: user) ? () => reviewResult(context, test) : null,
          ),
        ],
      ),
    );
  }
}
