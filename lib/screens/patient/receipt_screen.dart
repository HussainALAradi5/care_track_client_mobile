import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_spacing.dart';
import '../../constants/texts/payment_texts.dart';
import '../../controllers/billing/my_payments_controller.dart';
import '../../models/billing/receipt.dart';
import '../../widgets/common/feedback/app_snack.dart';
import '../../widgets/common/feedback/async_body.dart';
import '../../widgets/layout/page_heading.dart';
import '../../widgets/billing/receipt_details.dart';

/// One of the patient's own receipts.
class ReceiptScreen extends ConsumerWidget {
  const ReceiptScreen({super.key, required this.receiptId});

  final String receiptId;

  /// What is shown stays when loading again fails.
  Future<void> _refresh(BuildContext context, WidgetRef ref) async {
    try {
      ref.invalidate(myReceiptProvider(receiptId));
      await ref.read(myReceiptProvider(receiptId).future);
    } catch (error) {
      if (context.mounted) AppSnack.error(context, error);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => RefreshIndicator(
    onRefresh: () => _refresh(context, ref),
    child: ListView(
      padding: AppSpacing.page,
      children: [
        PageHeading(title: PaymentTexts.receipt),
        const SizedBox(height: AppSpacing.medium),
        AsyncBody<Receipt?>(
          value: ref.watch(myReceiptProvider(receiptId)),
          onRetry: () => ref.invalidate(myReceiptProvider(receiptId)),
          data: (r) => r == null ? const SizedBox.shrink() : ReceiptDetails(receipt: r),
        ),
      ],
    ),
  );
}
