import 'package:flutter/material.dart';

import '../../../../constants/app_spacing.dart';
import '../../../../models/ui/status_style.dart';
import '../../../../utilities/ui/tone_palette.dart';

/// One fact about allergies in its tone's colours: always an icon and words, with details and an action when it has any.
class AllergyNotice extends StatelessWidget {
  const AllergyNotice({super.key, required this.status, this.lines = const [], this.actionLabel, this.onAction});

  final StatusStyle status;
  final List<String> lines;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = toneColors(status.tone, theme.colorScheme);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.medium),
      decoration: BoxDecoration(color: colors.background, borderRadius: BorderRadius.circular(AppSpacing.medium)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.small,
        children: [
          Icon(status.icon, color: colors.foreground),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(status.label, style: theme.textTheme.titleSmall?.copyWith(color: colors.foreground)),
                for (final line in lines)
                  Text(line, style: theme.textTheme.bodyMedium?.copyWith(color: colors.foreground)),
                if (actionLabel != null)
                  TextButton(
                    style: TextButton.styleFrom(foregroundColor: colors.foreground, padding: EdgeInsets.zero),
                    onPressed: onAction,
                    child: Text(actionLabel!),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
