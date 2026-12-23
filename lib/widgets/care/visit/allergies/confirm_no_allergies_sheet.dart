import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../constants/texts/allergy_texts.dart';
import '../../../../controllers/care/patient_allergies_controller.dart';
import '../../../common/feedback/form_sheet.dart';

/// Records that the patient was asked and knows of no allergies.
class ConfirmNoAllergiesSheet extends ConsumerWidget {
  const ConfirmNoAllergiesSheet({super.key, required this.patientId});

  final String patientId;

  @override
  Widget build(BuildContext context, WidgetRef ref) => FormSheet(
    title: AllergyTexts.noneKnown,
    hint: AllergyTexts.confirmNoneHint,
    submitLabel: AllergyTexts.confirmNone,
    submitIcon: Icons.check_rounded,
    onSubmit: ref.read(patientAllergiesProvider(patientId).notifier).confirmNone,
    children: const [],
  );
}
