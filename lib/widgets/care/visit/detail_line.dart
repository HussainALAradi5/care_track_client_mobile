import 'package:flutter/material.dart';

import '../../../utilities/text/isolate.dart';
import '../../../constants/app_spacing.dart';

/// A small label over its value, for the facts of a visit.
class DetailLine extends StatelessWidget {
  const DetailLine({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.small),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          Text(isolate(value), style: theme.textTheme.bodyLarge),
        ],
      ),
    );
  }
}
