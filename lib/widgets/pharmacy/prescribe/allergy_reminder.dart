import 'package:flutter/material.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/texts/prescription_texts.dart';
import '../../care/visit/patient_history_page.dart';

/// Tells the doctor to look at the history before prescribing, and opens it over the form.
class AllergyReminder extends StatelessWidget {
  const AllergyReminder({super.key, required this.patientId});

  final String patientId;

  void _openHistory(BuildContext context) =>
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => PatientHistoryPage(patientId: patientId)));

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onTertiaryContainer;
    return Card(
      color: theme.colorScheme.tertiaryContainer,
      child: Padding(
        padding: AppSpacing.card,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.warning_amber_rounded, color: color),
            const SizedBox(width: AppSpacing.medium),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(PrescriptionTexts.checkAllergies, style: theme.textTheme.titleSmall?.copyWith(color: color)),
                  Text(PrescriptionTexts.checkAllergiesHint, style: theme.textTheme.bodyMedium?.copyWith(color: color)),
                  TextButton(
                    style: TextButton.styleFrom(foregroundColor: color, padding: EdgeInsets.zero),
                    onPressed: () => _openHistory(context),
                    child: const Text(PrescriptionTexts.openHistory),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
