import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../../constants/test_styles.dart';
import '../../constants/texts/test_texts.dart';
import '../../models/diagnostics/test_order.dart';
import '../../utilities/time/dates.dart';
import '../common/status/status_chip.dart';

/// One result waiting for a doctor: whose it is, which test, and whether it is urgent.
class TestToReviewTile extends StatelessWidget {
  const TestToReviewTile({super.key, required this.order, required this.onTap});

  final TestOrder order;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final latest = order.latest;
    final born = order.patientDateOfBirth;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        title: Text(order.testName),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.small,
          children: [
            Text(
              [order.patientName, born == null ? TestTexts.bornUnknown : TestTexts.born(calendarDay(born))].join(' · '),
            ),
            if (latest != null) Text(TestTexts.sentBy(latest.sentByName, shortDateTime(latest.sentAt))),
            Wrap(
              spacing: AppSpacing.small,
              runSpacing: AppSpacing.tiny,
              children: [
                if (latest?.isUrgent ?? false) const StatusChip(status: TestStyles.urgentResult),
                StatusChip(status: TestStyles.forStaff(order)),
              ],
            ),
          ],
        ),
        trailing: const Icon(Icons.chevron_right_rounded),
      ),
    );
  }
}
