import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../../constants/test_styles.dart';
import '../../models/diagnostics/test_result_value.dart';
import '../../utilities/diagnostics/test_value_format.dart';
import '../common/status/status_chip.dart';

/// One value of a laboratory result: what was measured, its range, and how they compare in words.
class ResultValueRow extends StatelessWidget {
  const ResultValueRow({super.key, required this.value});

  final TestResultValue value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value.name, style: theme.textTheme.labelLarge),
          Text(measured(value), style: theme.textTheme.titleMedium),
          Text(rangeOf(value), style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          const SizedBox(height: AppSpacing.tiny),
          StatusChip(status: TestStyles.comparison[value.comparison]!),
        ],
      ),
    );
  }
}
