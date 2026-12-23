import 'package:flutter/material.dart';

import '../../constants/texts/common_texts.dart';
import '../common/feedback/form_error.dart';

/// Why a picture is not shown, in its place, with another try.
class PictureFailure extends StatelessWidget {
  const PictureFailure({super.key, required this.error, required this.onRetry});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      FormError(error: error),
      TextButton.icon(
        onPressed: onRetry,
        icon: const Icon(Icons.refresh_rounded),
        label: const Text(CommonTexts.retry),
      ),
    ],
  );
}
