import '../../constants/texts/common_texts.dart';

/// Text of a confirmation or reason sheet.
class ConfirmConfig {
  const ConfirmConfig({
    required this.title,
    required this.message,
    required this.confirmLabel,
    this.keepLabel = CommonTexts.keep,
    this.danger = false,
  });

  final String title;
  final String message;
  final String confirmLabel;

  /// What not confirming is called, where "Keep it" would mislead.
  final String keepLabel;
  final bool danger;
}
