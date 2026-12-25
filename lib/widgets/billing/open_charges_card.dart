import 'package:flutter/material.dart';

import '../../constants/texts/payment_texts.dart';
import '../../models/billing/charge.dart';
import '../../utilities/accounting/money_format.dart';
import '../../utilities/text/isolate.dart';
import '../../utilities/time/dates.dart';

/// What the patient still has to pay, and where.
class OpenChargesCard extends StatelessWidget {
  const OpenChargesCard({super.key, required this.charges});

  final List<Charge> charges;

  /// "12.000 BHD", or "2.000 of 12.000 BHD" when a part is paid.
  static String left(Charge charge) {
    final left = formatMoney(charge.outstanding);
    return charge.outstanding < charge.amount
        ? PaymentTexts.leftOf(left, formatMoney(charge.amount))
        : PaymentTexts.amount(left);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (charges.isEmpty) {
      return Card(
        child: ListTile(
          leading: Icon(Icons.task_alt_rounded, color: theme.colorScheme.primary),
          title: Text(PaymentTexts.nothing),
        ),
      );
    }
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final charge in charges)
            ListTile(
              title: Text(PaymentTexts.charge(charge.type)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${calendarDay(onClock(charge.createdAt, charge.utcOffsetMinutes))} · '
                    '${isolate(charge.hospitalName)}',
                  ),
                  Text(left(charge), style: theme.textTheme.titleSmall),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(PaymentTexts.where, style: theme.textTheme.bodySmall),
          ),
        ],
      ),
    );
  }
}
