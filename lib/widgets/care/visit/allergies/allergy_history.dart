import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../constants/app_spacing.dart';
import '../../../../constants/texts/allergy_texts.dart';
import '../../../../controllers/care/patient_allergies_controller.dart';
import '../../../../enums/care/allergy_state.dart';
import '../../../common/feedback/app_snack.dart';
import '../../../common/feedback/form_sheet.dart';
import 'add_allergy_sheet.dart';
import 'allergy_body.dart';
import 'allergy_list.dart';
import 'close_allergy_sheet.dart';
import 'confirm_no_allergies_sheet.dart';

/// The allergies part of the patient's history: the list, with add, close and confirm none.
class AllergyHistory extends ConsumerWidget {
  const AllergyHistory({super.key, required this.patientId});

  final String patientId;

  Future<void> _open(BuildContext context, Widget sheet, String done) async {
    final sent = await showFormSheet(context, sheet);
    if (sent && context.mounted) AppSnack.success(context, done);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allergies = patientAllergiesProvider(patientId);
    return AllergyBody(
      value: ref.watch(allergies),
      onRetry: ref.read(allergies.notifier).reload,
      data: (overview) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.small,
        children: [
          AllergyList(
            overview: overview,
            onClose: (allergy) =>
                _open(context, CloseAllergySheet(patientId: patientId, allergy: allergy), AllergyTexts.closedDone),
          ),
          FilledButton.tonalIcon(
            onPressed: () => _open(context, AddAllergySheet(patientId: patientId), AllergyTexts.added),
            icon: const Icon(Icons.add_rounded),
            label: const Text(AllergyTexts.add),
          ),
          if (overview.state != AllergyState.recorded)
            OutlinedButton(
              onPressed: () =>
                  _open(context, ConfirmNoAllergiesSheet(patientId: patientId), AllergyTexts.confirmedNone),
              child: const Text(AllergyTexts.confirmNone),
            ),
        ],
      ),
    );
  }
}
