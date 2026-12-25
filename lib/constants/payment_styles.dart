import 'package:flutter/material.dart';

import '../enums/ui/status_tone.dart';
import '../models/ui/status_style.dart';
import 'texts/payment_texts.dart';

/// How a receipt that no longer counts in full reads and looks.
class PaymentStyles {
  const PaymentStyles._();

  static StatusStyle get cancelled =>
      StatusStyle(label: PaymentTexts.cancelled, tone: StatusTone.danger, icon: Icons.block_rounded);
  static StatusStyle get refunded =>
      StatusStyle(label: PaymentTexts.refunded, tone: StatusTone.warning, icon: Icons.currency_exchange_rounded);
}
