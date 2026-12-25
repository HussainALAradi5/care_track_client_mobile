import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../constants/app_spacing.dart';
import '../../constants/route_paths.dart';
import '../../constants/texts/payment_texts.dart';
import '../../controllers/billing/my_payments_controller.dart';
import '../../models/billing/charge.dart';
import '../../models/billing/receipt.dart';
import '../../widgets/billing/open_charges_card.dart';
import '../../widgets/billing/receipt_tile.dart';
import '../../widgets/common/feedback/app_snack.dart';
import '../../widgets/common/feedback/async_body.dart';
import '../../widgets/common/feedback/paged_list.dart';
import '../../widgets/layout/page_heading.dart';

/// What the patient still has to pay at every hospital, and their receipts, newest first.
class PaymentsScreen extends ConsumerWidget {
  const PaymentsScreen({super.key});

  /// What is shown stays when loading again fails.
  Future<void> _refresh(BuildContext context, WidgetRef ref) async {
    try {
      ref.invalidate(myOpenChargesProvider);
      await Future.wait([ref.read(myOpenChargesProvider.future), ref.read(myReceiptsProvider.notifier).refresh()]);
    } catch (error) {
      if (context.mounted) AppSnack.error(context, error);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final heading = Theme.of(context).textTheme.titleMedium;
    return RefreshIndicator(
      onRefresh: () => _refresh(context, ref),
      child: ListView(
        padding: AppSpacing.page,
        children: [
          PageHeading(title: PaymentTexts.title, subtitle: PaymentTexts.subtitle),
          const SizedBox(height: AppSpacing.large),
          Text(PaymentTexts.toPay, style: heading),
          const SizedBox(height: AppSpacing.small),
          AsyncBody<List<Charge>>(
            value: ref.watch(myOpenChargesProvider),
            onRetry: () => ref.invalidate(myOpenChargesProvider),
            skeletonRows: 1,
            data: (charges) => OpenChargesCard(charges: charges),
          ),
          const SizedBox(height: AppSpacing.large),
          Text(PaymentTexts.receipts, style: heading),
          const SizedBox(height: AppSpacing.small),
          PagedList<Receipt>(
            value: ref.watch(myReceiptsProvider),
            idOf: (r) => r.id,
            emptyIcon: Icons.receipt_long_outlined,
            emptyTitle: PaymentTexts.noReceipts,
            emptyHint: PaymentTexts.noReceiptsHint,
            onRetry: () => ref.invalidate(myReceiptsProvider),
            onLoadMore: () => ref.read(myReceiptsProvider.notifier).loadMore(),
            itemBuilder: (r) => ReceiptTile(receipt: r, onTap: () => context.push(RoutePaths.receipt(r.id))),
          ),
        ],
      ),
    );
  }
}
