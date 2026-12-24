import 'package:flutter/material.dart';

import '../../../constants/allergy_styles.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/control_styles.dart';
import '../../../constants/texts/allergy_texts.dart';
import '../../../constants/texts/prescription_texts.dart';
import '../../../models/pharmacy/prescription_check.dart';
import '../../../models/pharmacy/prescription_draft.dart';
import '../../../models/pharmacy/prescription_draft_item.dart';
import '../../../validations/pharmacy/prescription_amounts.dart';
import '../../care/visit/record_card.dart';

/// The last step: the whole list as it will be sent, so a wrong amount is seen before the patient hears of it.
class PrescribeConfirmStep extends StatelessWidget {
  const PrescribeConfirmStep({super.key, required this.draft, required this.check});

  /// Complete.
  final PrescriptionDraft draft;
  final PrescriptionCheck check;

  /// The allergy and the reason again, or that the medicine was not checked.
  List<String> _allergyLines(PrescriptionDraftItem item) {
    final found = check.shown(item.medicine!.id);
    return [
      if (found != null) AllergyStyles.medicine(found, check.overview).label,
      if (item.allergyReason.trim().isNotEmpty) AllergyTexts.prescribedAnyway(item.allergyReason.trim()),
    ];
  }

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
            status: controlStyles[item.medicine!.control],
            lines: [
              PrescriptionTexts.instructions(item.dose.trim(), item.route.trim(), item.frequency.trim()),
              PrescriptionTexts.supply(parseDays(item.days)!, parseAmount(item.amount)!),
              if (item.isSemiControlled) PrescriptionTexts.semiControlledNote,
              ..._allergyLines(item),
            ],
          ),
        ),
    ],
  );
}
