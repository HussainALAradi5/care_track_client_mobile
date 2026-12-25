import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../../constants/texts/payment_texts.dart';
import '../../models/billing/receipt.dart';
import '../../utilities/accounting/money_format.dart';
import '../../utilities/text/isolate.dart';
import '../../utilities/time/dates.dart';
import '../care/visit/detail_line.dart';
import '../common/display/section_card.dart';

/// A whole receipt. It never names a doctor, a department, or a medicine.
class ReceiptDetails extends StatelessWidget {
  const ReceiptDetails({super.key, required this.receipt});

  final Receipt receipt;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final r = receipt;
    final paidAt = onClock(r.paidAt, r.utcOffsetMinutes);
    final zone = otherZoneName(r.timeZone, r.utcOffsetMinutes, r.paidAt);
    final day = '${calendarDay(paidAt)} · ${timeOfDayLabel(paidAt)}';
    final open = r.lines.fold<num>(0, (sum, line) => sum + line.outstanding);
    Widget money(String label, num amount, {bool strong = false}) => Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.small),
      child: Row(
        children: [
          Expanded(child: Text(label, style: strong ? theme.textTheme.titleMedium : null)),
          Text(
            PaymentTexts.amount(formatMoney(amount)),
            style: (strong ? theme.textTheme.titleMedium : const TextStyle())?.copyWith(
              decoration: strong && r.isCancelled ? TextDecoration.lineThrough : null,
            ),
          ),
        ],
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.medium,
      children: [
        if (r.isCancelled)
          Card(
            color: theme.colorScheme.errorContainer,
            child: ListTile(
              textColor: theme.colorScheme.onErrorContainer,
              title: Text(PaymentTexts.cancelled),
              subtitle: Text(PaymentTexts.cancelledNote),
            ),
          ),
        SectionCard(
          title: isolate(r.hospitalName),
          children: [
            Text('${isolate(r.hospitalAddress)} · ${isolate(r.hospitalCity)}'),
            const SizedBox(height: AppSpacing.medium),
            DetailLine(label: PaymentTexts.receipt, value: r.number),
            DetailLine(label: PaymentTexts.patient, value: r.patientName),
            DetailLine(label: PaymentTexts.date, value: zone == null ? day : '$day ($zone)'),
            DetailLine(label: PaymentTexts.method, value: PaymentTexts.methodName(r.method)),
            if (r.reference != null) DetailLine(label: PaymentTexts.reference, value: r.reference!),
            DetailLine(label: PaymentTexts.takenBy, value: r.takenByName),
          ],
        ),
        SectionCard(
          title: PaymentTexts.total,
          children: [
            for (final line in r.lines)
              money(
                '${PaymentTexts.charge(line.type)} · ${calendarDay(onClock(line.chargedAt, r.utcOffsetMinutes))}',
                line.amount,
              ),
            const Divider(),
            money(PaymentTexts.total, r.amount, strong: true),
            if (r.refundedAmount > 0) money(PaymentTexts.givenBack, r.refundedAmount),
            if (open > 0 && !r.isCancelled) money(PaymentTexts.stillOpen, open),
          ],
        ),
      ],
    );
  }
}
