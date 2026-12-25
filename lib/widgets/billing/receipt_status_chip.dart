import 'package:flutter/material.dart';

import '../../constants/payment_styles.dart';
import '../../models/billing/receipt.dart';
import '../common/status/status_chip.dart';

/// What happened to a receipt since it was paid; nothing for most.
class ReceiptStatusChip extends StatelessWidget {
  const ReceiptStatusChip({super.key, required this.receipt});

  final Receipt receipt;

  @override
  Widget build(BuildContext context) {
    if (receipt.isCancelled) return StatusChip(status: PaymentStyles.cancelled);
    if (receipt.refundedAmount > 0) return StatusChip(status: PaymentStyles.refunded);
    return const SizedBox.shrink();
  }
}
