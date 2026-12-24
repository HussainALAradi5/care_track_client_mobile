import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../../constants/prescription_styles.dart';
import '../../constants/texts/prescription_texts.dart';
import '../../models/pharmacy/prescription.dart';
import '../../utilities/time/dates.dart';
import '../care/visit/detail_line.dart';
import '../common/display/section_card.dart';
import '../common/status/status_chip.dart';
import 'prescription_medicines.dart';

/// What the patient reads of one prescription: where it stands, who prescribed it where and when, and each medicine.
class MyPrescriptionDetails extends StatelessWidget {
  const MyPrescriptionDetails({super.key, required this.prescription});

  final Prescription prescription;

  @override
  Widget build(BuildContext context) {
    final hint = prescription.needsPaper
        ? PrescriptionTexts.semiControlledHint
        : PrescriptionTexts.patientHints[prescription.status];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: StatusChip(status: PrescriptionStyles.status[prescription.status]!),
        ),
        if (hint != null) ...[
          const SizedBox(height: AppSpacing.small),
          Text(hint, style: Theme.of(context).textTheme.titleSmall),
        ],
        const SizedBox(height: AppSpacing.medium),
        SectionCard(
          title: PrescriptionTexts.medicines,
          icon: Icons.medication_rounded,
          children: [PrescriptionMedicines(prescription: prescription)],
        ),
        const SizedBox(height: AppSpacing.medium),
        Card(
          child: Padding(
            padding: AppSpacing.card,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DetailLine(label: PrescriptionTexts.doctor, value: prescription.prescriberName),
                DetailLine(label: PrescriptionTexts.hospital, value: prescription.hospitalName),
                DetailLine(label: PrescriptionTexts.date, value: longDate(prescription.issuedAt)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
