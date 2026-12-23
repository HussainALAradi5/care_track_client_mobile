import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_spacing.dart';
import '../../constants/texts/prescription_texts.dart';
import '../../controllers/pharmacy/my_prescriptions_controller.dart';
import '../../models/pharmacy/prescription.dart';
import '../../widgets/common/feedback/app_snack.dart';
import '../../widgets/common/feedback/async_body.dart';
import '../../widgets/layout/page_heading.dart';
import '../../widgets/pharmacy/my_prescription_details.dart';

/// One of the patient's own prescriptions.
class PrescriptionScreen extends ConsumerWidget {
  const PrescriptionScreen({super.key, required this.prescriptionId});

  final String prescriptionId;

  /// What is shown stays when loading again fails.
  Future<void> _refresh(BuildContext context, WidgetRef ref) async {
    try {
      ref.invalidate(myPrescriptionProvider(prescriptionId));
      await ref.read(myPrescriptionProvider(prescriptionId).future);
    } catch (error) {
      if (context.mounted) AppSnack.error(context, error);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => RefreshIndicator(
    onRefresh: () => _refresh(context, ref),
    child: ListView(
      padding: AppSpacing.page,
      children: [
        const PageHeading(title: PrescriptionTexts.one),
        const SizedBox(height: AppSpacing.medium),
        AsyncBody<Prescription?>(
          value: ref.watch(myPrescriptionProvider(prescriptionId)),
          onRetry: () => ref.invalidate(myPrescriptionProvider(prescriptionId)),
          data: (p) => p == null ? const SizedBox.shrink() : MyPrescriptionDetails(prescription: p),
        ),
      ],
    ),
  );
}
