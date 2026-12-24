import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../../constants/control_styles.dart';
import '../../constants/texts/allergy_texts.dart';
import '../../constants/texts/prescription_texts.dart';
import '../../enums/pharmacy/prescription_status.dart';
import '../../models/pharmacy/prescription.dart';
import '../../utilities/time/dates.dart';
import '../care/visit/record_card.dart';

/// Each medicine of a prescription and how to take it; while it is partly collected, also what was given and is left.
class PrescriptionMedicines extends StatelessWidget {
  const PrescriptionMedicines({super.key, required this.prescription, this.forStaff = false});

  final Prescription prescription;

  /// Also shows why the doctor prescribed a medicine despite an allergy.
  final bool forStaff;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: AppSpacing.small,
    children: [
      for (final item in prescription.items)
        RecordCard(
          key: ValueKey(item.id),
          title: PrescriptionTexts.named(item.medicineName, item.strength),
          meta: PrescriptionTexts.forms[item.form]!,
          status: controlStyles[item.control],
          lines: [
            PrescriptionTexts.instructions(item.dose, item.route, item.frequency),
            PrescriptionTexts.supply(item.durationDays, item.quantity),
            if (prescription.status == PrescriptionStatus.partiallyCollected)
              PrescriptionTexts.collected(item.collectedQuantity, item.remainingQuantity),
            if (prescription.needsPaper)
              if (item.collectNow case final amount?)
                [
                  PrescriptionTexts.collectNow(amount),
                  if (item.restOn case final day?) PrescriptionTexts.restOn(calendarDay(day)),
                ].join(' · '),
            if (item.allergyReason case final reason? when forStaff) AllergyTexts.prescribedAnyway(reason),
          ],
        ),
    ],
  );
}
