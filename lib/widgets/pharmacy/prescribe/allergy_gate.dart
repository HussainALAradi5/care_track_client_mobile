import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/texts/allergy_texts.dart';
import '../../../constants/texts/common_texts.dart';
import '../../../controllers/care/patient_allergies_controller.dart';
import '../../../models/pharmacy/prescription_check.dart';
import '../../../models/pharmacy/prescription_draft.dart';

/// Above the form's button: why allergies hold the prescription back, and nothing when they don't.
class AllergyGate extends ConsumerWidget {
  const AllergyGate({super.key, required this.patientId, required this.check, required this.draft});

  final String patientId;
  final PrescriptionCheck check;
  final PrescriptionDraft draft;

  String get _reason {
    if (check.covers(draft)) return AllergyTexts.reasonNeeded;
    return check.hasFailed ? AllergyTexts.cannotCheck : AllergyTexts.checking;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (check.allows(draft)) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(liveRegion: true, child: Text(_reason)),
        if (check.hasFailed)
          TextButton.icon(
            onPressed: ref.read(patientAllergiesProvider(patientId).notifier).reload,
            icon: const Icon(Icons.refresh_rounded),
            label: const Text(CommonTexts.retry),
          ),
      ],
    );
  }
}
