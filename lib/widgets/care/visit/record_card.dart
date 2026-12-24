import 'package:flutter/material.dart';

import '../../../utilities/text/isolate.dart';
import '../../../constants/app_spacing.dart';
import '../../../models/ui/status_style.dart';
import '../../common/status/status_chip.dart';

/// One written record of the patient's: a treatment or a history entry.
class RecordCard extends StatelessWidget {
  const RecordCard({super.key, required this.title, required this.meta, this.status, this.lines = const []});

  final String title;

  /// Who and when, in a quiet line under the title.
  final String meta;
  final StatusStyle? status;
  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card.outlined(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: AppSpacing.card,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(child: Text(title, style: theme.textTheme.titleSmall)),
                if (status != null) StatusChip(status: status!),
              ],
            ),
            Text(meta, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            for (final line in lines) ...[
              const SizedBox(height: AppSpacing.tiny),
              Text(isolate(line), style: theme.textTheme.bodyMedium),
            ],
          ],
        ),
      ),
    );
  }
}
