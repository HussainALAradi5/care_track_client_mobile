import 'package:flutter/material.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/texts/prescription_texts.dart';
import '../../../models/pharmacy/prescription_draft.dart';
import '../../../validations/pharmacy/prescription_amounts.dart';
import '../../care/visit/record_card.dart';

/// The last step: the whole list as it will be sent, so a wrong amount is seen before the patient hears of it.
class PrescribeConfirmStep extends StatelessWidget {
  const PrescribeConfirmStep({super.key, required this.draft});

  /// Complete.
  final PrescriptionDraft draft;

  @override
  Widget build(BuildContext context) => ListView(
    padding: AppSpacing.page,
    children: [
      Text(PrescriptionTexts.confirmTitle, style: Theme.of(context).textTheme.titleLarge),
      const Text(PrescriptionTexts.confirmHint),
      for (final (index, item) in draft.items.indexed)
        Padding(
          padding: const EdgeInsets.only(top: AppSpacing.medium),
          child: RecordCard(
            title: item.medicine!.label,
            meta: PrescriptionTexts.medicineNumber(index + 1),
            lines: [
              PrescriptionTexts.instructions(item.dose.trim(), item.route.trim(), item.frequency.trim()),
              PrescriptionTexts.supply(parseDays(item.days)!, parseAmount(item.amount)!),
            ],
          ),
        ),
    ],
  );
}
