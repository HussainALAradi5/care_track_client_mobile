import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../../constants/test_styles.dart';
import '../../constants/texts/test_texts.dart';
import '../../enums/diagnostics/test_priority.dart';
import '../../models/diagnostics/test_order.dart';
import '../../utilities/files/files_of.dart';
import '../../utilities/time/dates.dart';
import '../common/status/status_chip.dart';
import 'earlier_results.dart';
import 'test_result_view.dart';

/// One test as the care team reads it: where it stands, the question, and its result with the earlier versions.
class TestOrderCard extends StatelessWidget {
  const TestOrderCard({super.key, required this.order, this.onReview, this.onCancel});

  final TestOrder order;

  /// Null when this person cannot review it, or nothing waits for a review.
  final VoidCallback? onReview;

  /// Null when this person cannot cancel it, or it is too late.
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final latest = order.latest;
    final pathOf = staffFilePath(order);
    return Card.outlined(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: AppSpacing.card,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.small,
          children: [
            Text(order.testName, style: theme.textTheme.titleSmall),
            Wrap(
              spacing: AppSpacing.small,
              runSpacing: AppSpacing.tiny,
              children: [
                StatusChip(status: TestStyles.forStaff(order)),
                if (order.priority == TestPriority.urgent) const StatusChip(status: TestStyles.urgent),
              ],
            ),
            Text(
              '${TestTexts.kinds[order.kind]} · ${TestTexts.orderedBy(order.orderedByName, shortDateTime(order.orderedAt))}',
              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
            if (order.closeReason case final reason?) Text(TestTexts.closeReason(order.closedByName, reason)),
            if (order.question case final question?) Text(TestTexts.questionLine(question)),
            if (order.preparation case final preparation? when latest == null)
              Text(TestTexts.preparationLine(preparation)),
            if (latest != null) ...[const Divider(), TestResultView(result: latest, pathOf: pathOf)],
            if (order.earlier.isNotEmpty) EarlierResults(results: order.earlier, pathOf: pathOf),
            if (onReview != null)
              FilledButton.tonalIcon(
                onPressed: onReview,
                icon: const Icon(Icons.rate_review_rounded),
                label: const Text(TestTexts.review),
              ),
            if (onCancel != null)
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton.icon(
                  style: TextButton.styleFrom(foregroundColor: theme.colorScheme.error),
                  onPressed: onCancel,
                  icon: const Icon(Icons.block_rounded),
                  label: const Text(TestTexts.cancel),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
