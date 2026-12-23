import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/texts/prescription_texts.dart';
import '../../../controllers/pharmacy/prescription_draft_controller.dart';
import '../../care/visit/allergies/allergy_line.dart';
import 'medicine_fields_card.dart';

/// The first step: the patient's allergies, then a card for each medicine, up to the server's limit.
class PrescribeMedicinesStep extends ConsumerWidget {
  const PrescribeMedicinesStep({super.key, required this.appointmentId, required this.patientId});

  final String appointmentId;
  final String patientId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(prescriptionDraftProvider(appointmentId));
    return ListView(
      padding: AppSpacing.page,
      children: [
        AllergyLine(patientId: patientId, alwaysLinked: true),
        for (final (index, item) in draft.items.indexed)
          Padding(
            key: ValueKey(item.key),
            padding: const EdgeInsets.only(top: AppSpacing.medium),
            child: MedicineFieldsCard(
              appointmentId: appointmentId,
              item: item,
              number: index + 1,
              canRemove: draft.canRemove,
            ),
          ),
        if (draft.canAdd) ...[
          const SizedBox(height: AppSpacing.medium),
          OutlinedButton.icon(
            onPressed: ref.read(prescriptionDraftProvider(appointmentId).notifier).addItem,
            icon: const Icon(Icons.add_rounded),
            label: const Text(PrescriptionTexts.addMedicine),
          ),
        ],
      ],
    );
  }
}
