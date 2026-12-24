import 'package:flutter/material.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/control_styles.dart';
import '../../../constants/texts/prescription_texts.dart';
import '../../../models/pharmacy/prescription_draft_item.dart';
import '../../common/status/status_chip.dart';

/// What a semi-controlled medicine needs, or that a controlled one can't be prescribed here. Nothing for the others.
class MedicineControlNote extends StatelessWidget {
  const MedicineControlNote({super.key, required this.item});

  final PrescriptionDraftItem item;

  @override
  Widget build(BuildContext context) {
    final style = controlStyles[item.medicine?.control];
    if (style == null) return const SizedBox.shrink();
    final color = item.isControlled ? Theme.of(context).colorScheme.error : null;
    return Semantics(
      liveRegion: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.tiny,
        children: [
          StatusChip(status: style),
          Text(
            item.isControlled ? PrescriptionTexts.controlledRefused : PrescriptionTexts.semiControlledNote,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
