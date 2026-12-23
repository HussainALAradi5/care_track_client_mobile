import 'package:flutter/material.dart';

import '../../../utilities/http/error_message.dart';

/// Why a form was refused, above its button and read out at once.
class FormError extends StatelessWidget {
  const FormError({super.key, required this.error});

  final Object error;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      liveRegion: true,
      child: Text(errorMessageOf(error), style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.error)),
    );
  }
}
