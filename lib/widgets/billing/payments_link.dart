import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../constants/route_paths.dart';
import '../../constants/texts/payment_texts.dart';
import '../../controllers/billing/my_payments_controller.dart';
import '../common/display/link_card.dart';

/// The Overview's way to the patient's payments; it says when something is still to pay.
class PaymentsLink extends ConsumerWidget {
  const PaymentsLink({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Only a hint: without an answer the card still leads there.
    final open = ref.watch(myOpenChargesProvider).value?.length ?? 0;
    return LinkCard(
      icon: Icons.payments_rounded,
      title: PaymentTexts.title,
      subtitle: open == 0 ? PaymentTexts.subtitle : PaymentTexts.open(open),
      onTap: () => context.push(RoutePaths.payments),
    );
  }
}
