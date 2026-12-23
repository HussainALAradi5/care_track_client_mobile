import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_spacing.dart';
import '../../constants/texts/test_texts.dart';
import '../../controllers/auth/auth_controller.dart';
import '../../controllers/diagnostics/visit_tests_controller.dart';
import '../../controllers/identity/staff_context_controller.dart';
import '../../models/care/visit.dart';
import '../../models/diagnostics/test_order.dart';
import '../../utilities/care/visit_actions.dart';
import '../../utilities/diagnostics/test_actions.dart';
import '../../utilities/http/settled_value.dart';
import '../common/display/section_card.dart';
import '../common/feedback/app_snack.dart';
import '../common/feedback/form_sheet.dart';
import '../common/feedback/paged_list.dart';
import 'cancel_test_sheet.dart';
import 'order/order_tests_form.dart';
import 'review_result_sheet.dart';
import 'test_order_card.dart';

/// The visit's tests with their results, newest first, with Order tests for its doctor from the start of the visit.
class TestsSection extends ConsumerWidget {
  const TestsSection({super.key, required this.appointmentId, required this.visit});

  final String appointmentId;
  final Visit visit;

  Future<void> _cancel(BuildContext context, TestOrder order) async {
    final sent = await showFormSheet(context, CancelTestSheet(order: order));
    if (sent && context.mounted) AppSnack.success(context, TestTexts.cancelled);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = visit.session;
    if (session == null) {
      return const SectionCard(
        title: TestTexts.title,
        icon: Icons.science_rounded,
        children: [Text(TestTexts.visitNotStarted)],
      );
    }
    final provider = visitTestsProvider(session.id);
    final hospital = ref.watch(selectedStaffHospitalProvider);
    final user = ref.watch(authControllerProvider).value;
    return SectionCard(
      title: TestTexts.title,
      icon: Icons.science_rounded,
      children: [
        PagedList<TestOrder>(
          value: failureOverEmpty(ref.watch(provider)),
          insideCard: true,
          idOf: (o) => o.id,
          emptyIcon: Icons.science_outlined,
          emptyTitle: TestTexts.nothingOrdered,
          onRetry: () => ref.invalidate(provider),
          onLoadMore: () => ref.read(provider.notifier).loadMore(),
          itemBuilder: (o) => TestOrderCard(
            order: o,
            onReview: canReviewTest(o, hospital: hospital, user: user)
                ? () => reviewResult(context, (hospitalId: hospital!.hospitalId, orderId: o.id))
                : null,
            onCancel: canCancelTest(o, hospital: hospital, user: user, responsibleId: session.responsibleClinicianId)
                ? () => _cancel(context, o)
                : null,
          ),
        ),
        if (visitActionsOf(visit, hospital: hospital, userId: user?.userId).orderTests) ...[
          const SizedBox(height: AppSpacing.medium),
          FilledButton.tonalIcon(
            onPressed: () => openOrderTestsForm(context, appointmentId: appointmentId),
            icon: const Icon(Icons.add_rounded),
            label: const Text(TestTexts.order),
          ),
        ],
      ],
    );
  }
}
