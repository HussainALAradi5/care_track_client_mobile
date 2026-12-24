import '../../constants/texts/common_texts.dart';

/// Text of a confirmation or reason sheet.
class ConfirmConfig {
  ConfirmConfig({
    required this.title,
    required this.message,
    required this.confirmLabel,
    String? keepLabel,
    this.danger = false,
  }) : keepLabel = keepLabel ?? CommonTexts.keep;

  final String title;
  final String message;
  final String confirmLabel;

  /// What not confirming is called, where "Keep it" would mislead.
  final String keepLabel;
  final bool danger;
}
