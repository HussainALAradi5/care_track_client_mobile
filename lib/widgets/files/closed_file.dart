import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../../models/ui/status_style.dart';

/// A file that cannot be opened, and why.
class ClosedFile extends StatelessWidget {
  const ClosedFile({super.key, required this.style});

  final StatusStyle style;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: AppSpacing.small),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.small,
      children: [
        Icon(style.icon, size: AppSpacing.iconSmall),
        Flexible(child: Text(style.label)),
      ],
    ),
  );
}
