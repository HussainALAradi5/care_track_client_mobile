import 'package:flutter/material.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/texts/test_texts.dart';
import '../../../enums/diagnostics/test_priority.dart';
import '../../../models/diagnostics/test_order_draft_item.dart';
import '../../../models/ui/filter_option.dart';
import '../../common/inputs/filter_chips.dart';

/// One chosen test of the form, with how soon it is needed.
class OrderedTestCard extends StatelessWidget {
  const OrderedTestCard({
    super.key,
    required this.item,
    required this.number,
    required this.onPriority,
    required this.onRemove,
  });

  final TestOrderDraftItem item;

  /// Its place on the list, from 1.
  final int number;
  final ValueChanged<TestPriority> onPriority;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: AppSpacing.card,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.small,
          children: [
            Row(
              children: [
                Expanded(child: Text(item.type.name, style: theme.textTheme.titleMedium)),
                IconButton(
                  tooltip: TestTexts.removeTest(number),
                  onPressed: onRemove,
                  icon: const Icon(Icons.delete_outline_rounded),
                ),
              ],
            ),
            Text(TestTexts.kinds[item.type.kind]!, style: theme.textTheme.bodySmall),
            FilterChips<TestPriority>(
              options: [for (final e in TestTexts.priorities.entries) FilterOption(value: e.key, label: e.value)],
              selected: item.priority,
              onSelected: (priority) => onPriority(priority!),
            ),
          ],
        ),
      ),
    );
  }
}
