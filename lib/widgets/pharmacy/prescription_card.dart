import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../../constants/prescription_styles.dart';
import '../../constants/texts/prescription_texts.dart';
import '../../models/pharmacy/prescription.dart';
import '../../utilities/time/dates.dart';
import '../common/status/status_chip.dart';
import 'prescription_medicines.dart';

/// One prescription as the care team reads it on the visit; Cancel only for who may do it.
class PrescriptionCard extends StatelessWidget {
  const PrescriptionCard({super.key, required this.prescription, this.onCancel});

  final Prescription prescription;

  /// Null when this person cannot cancel it, or it is too late.
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final reason = prescription.cancelReason;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '${prescription.prescriberName} · ${shortDateTime(prescription.issuedAt)}',
                style: theme.textTheme.titleSmall,
              ),
            ),
            const SizedBox(width: AppSpacing.small),
            StatusChip(status: PrescriptionStyles.status[prescription.status]!),
          ],
        ),
        const SizedBox(height: AppSpacing.small),
        if (reason != null) ...[Text(PrescriptionTexts.cancelReason(reason)), const SizedBox(height: AppSpacing.small)],
        PrescriptionMedicines(prescription: prescription, forStaff: true),
        if (prescription.needsPaper) ...[
          const SizedBox(height: AppSpacing.small),
          Text(PrescriptionTexts.printOnWebsite, style: theme.textTheme.bodySmall),
        ],
        if (onCancel != null)
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton.icon(
              style: TextButton.styleFrom(foregroundColor: theme.colorScheme.error),
              onPressed: onCancel,
              icon: const Icon(Icons.block_rounded),
              label: const Text(PrescriptionTexts.cancel),
            ),
          ),
      ],
    );
  }
}
