import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/allergy_styles.dart';
import '../../../constants/app_spacing.dart';
import '../../../controllers/pharmacy/prescription_check_controller.dart';
import '../../../models/pharmacy/prescription_draft_item.dart';
import '../../care/visit/allergies/allergy_notice.dart';
import '../../care/visit/allergies/allergy_skeleton.dart';
import 'allergy_reason_field.dart';

/// Under a chosen medicine: how it compares with the patient's allergies, and for a match why it is still needed.
class MedicineAllergyResultView extends ConsumerWidget {
  const MedicineAllergyResultView({super.key, required this.appointmentId, required this.item});

  final String appointmentId;

  /// With a medicine.
  final PrescriptionDraftItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final check = ref.watch(prescriptionCheckProvider(appointmentId));
    final found = check.shown(item.medicine!.id);
    if (found == null) {
      return check.failedMedicines.contains(item.medicine!.id)
          ? const AllergyNotice(status: AllergyStyles.checkFailed)
          : const AllergySkeleton();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.medium,
      children: [
        AllergyNotice(status: AllergyStyles.medicine(found, check.overview)),
        if (found.isMatch)
          AllergyReasonField(
            key: ValueKey(found.medicineId),
            appointmentId: appointmentId,
            item: item,
            shownIds: [for (final allergy in found.allergies) allergy.id],
            isOutdated: check.hasOutdatedReason(item),
          ),
      ],
    );
  }
}
