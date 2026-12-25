import 'package:flutter/material.dart';

import '../../constants/texts/payment_texts.dart';
import '../../models/billing/receipt.dart';
import '../../utilities/accounting/money_format.dart';
import '../../utilities/text/isolate.dart';
import '../../utilities/time/dates.dart';
import 'receipt_status_chip.dart';

/// One of the patient's receipts in the list: how much, where, and when.
class ReceiptTile extends StatelessWidget {
  const ReceiptTile({super.key, required this.receipt, required this.onTap});

  final Receipt receipt;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
    clipBehavior: Clip.antiAlias,
    child: ListTile(
      onTap: onTap,
      title: Text(
        PaymentTexts.amount(formatMoney(receipt.amount)),
        style: receipt.isCancelled ? const TextStyle(decoration: TextDecoration.lineThrough) : null,
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(isolate(receipt.hospitalName)),
          Text(
            '${calendarDay(onClock(receipt.paidAt, receipt.utcOffsetMinutes))} · '
            '${PaymentTexts.methodName(receipt.method)}',
          ),
          ReceiptStatusChip(receipt: receipt),
        ],
      ),
      trailing: const Icon(Icons.chevron_right_rounded),
    ),
  );
}
