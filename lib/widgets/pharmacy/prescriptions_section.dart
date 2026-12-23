import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_spacing.dart';
import '../../constants/texts/prescription_texts.dart';
import '../../controllers/auth/auth_controller.dart';
import '../../controllers/identity/staff_context_controller.dart';
import '../../controllers/pharmacy/visit_prescriptions_controller.dart';
import '../../models/care/visit.dart';
import '../../models/pharmacy/prescription.dart';
import '../../utilities/care/visit_actions.dart';
import '../../utilities/pharmacy/prescription_actions.dart';
import '../common/display/section_card.dart';
import '../common/feedback/app_snack.dart';
import '../common/feedback/form_sheet.dart';
import '../common/feedback/paged_list.dart';
import 'cancel_prescription_sheet.dart';
import 'prescribe/prescribe_form.dart';
import 'prescription_card.dart';

/// What was prescribed after the visit, newest first, with Prescribe for its doctor once it is finished.
class PrescriptionsSection extends ConsumerWidget {
  const PrescriptionsSection({super.key, required this.appointmentId, required this.visit});

  final String appointmentId;
  final Visit visit;

  Future<void> _cancel(BuildContext context, String sessionId, Prescription prescription) async {
    final sheet = CancelPrescriptionSheet(sessionId: sessionId, prescriptionId: prescription.id);
    final sent = await showFormSheet(context, sheet);
    if (sent && context.mounted) AppSnack.success(context, PrescriptionTexts.cancelled);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = visit.session;
    if (session == null || !session.isFinished) {
      return const SectionCard(
        title: PrescriptionTexts.title,
        icon: Icons.medication_rounded,
        children: [Text(PrescriptionTexts.visitNotFinished)],
      );
    }
    final provider = visitPrescriptionsProvider(session.id);
    final hospital = ref.watch(selectedStaffHospitalProvider);
    final userId = ref.watch(signedInUserIdProvider);
    return SectionCard(
      title: PrescriptionTexts.title,
      icon: Icons.medication_rounded,
      children: [
        PagedList<Prescription>(
          value: ref.watch(provider),
          insideCard: true,
          idOf: (p) => p.id,
          emptyIcon: Icons.medication_outlined,
          emptyTitle: PrescriptionTexts.nothingPrescribed,
          onRetry: () => ref.invalidate(provider),
          onLoadMore: () => ref.read(provider.notifier).loadMore(),
          itemBuilder: (p) => PrescriptionCard(
            prescription: p,
            onCancel: canCancelPrescription(p, hospital: hospital, userId: userId)
                ? () => _cancel(context, session.id, p)
                : null,
          ),
        ),
        if (visitActionsOf(visit, hospital: hospital, userId: userId).prescribe) ...[
          const SizedBox(height: AppSpacing.medium),
          FilledButton.tonalIcon(
            onPressed: () => openPrescribeForm(context, appointmentId: appointmentId, patientId: visit.patientId),
            icon: const Icon(Icons.add_rounded),
            label: const Text(PrescriptionTexts.prescribe),
          ),
        ],
      ],
    );
  }
}
