import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/texts/takeover_texts.dart';
import '../../../constants/texts/visit_texts.dart';
import '../../../controllers/auth/auth_controller.dart';
import '../../../controllers/care/takeover_controller.dart';
import '../../../controllers/care/visit_treatments_controller.dart';
import '../../../controllers/identity/staff_context_controller.dart';
import '../../../models/care/clinical_session.dart';
import '../../../models/care/handover_candidate.dart';
import '../../../models/care/visit.dart';
import '../../../utilities/care/visit_actions.dart';
import '../../common/feedback/app_snack.dart';
import '../../common/feedback/form_sheet.dart';
import 'add_treatment_sheet.dart';
import 'handover_sheet.dart';
import 'treatment_list.dart';

/// What was done in the visit, with Add treatment and Hand over for the responsible doctor while it is open.
class VisitTreatments extends ConsumerWidget {
  const VisitTreatments({super.key, required this.appointmentId, required this.visit, required this.session});

  final String appointmentId;
  final Visit visit;
  final ClinicalSession session;

  Future<void> _add(BuildContext context) async {
    final sent = await showFormSheet(context, AddTreatmentSheet(appointmentId: appointmentId));
    if (sent && context.mounted) AppSnack.success(context, VisitTexts.treatmentAdded);
  }

  /// The sheet says who was chosen, because the visit's own answer may arrive after the page has moved on.
  Future<void> _handOver(BuildContext context) async {
    HandoverCandidate? chosen;
    final sheet = HandoverSheet(appointmentId: appointmentId, session: session, onSent: (to) => chosen = to);
    final sent = await showFormSheet(context, sheet);
    if (!sent || !context.mounted || chosen == null) return;
    final HandoverCandidate(:name, :inRoom) = chosen!;
    AppSnack.success(context, inRoom ? VisitTexts.handedOver(name) : TakeoverTexts.asked(name));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = visitTreatmentsProvider(session.id);
    final actions = visitActionsOf(
      visit,
      hospital: ref.watch(selectedStaffHospitalProvider),
      userId: ref.watch(signedInUserIdProvider),
    );
    // One colleague at a time: the request that waits is withdrawn first.
    final canHandOver = actions.handOver && ref.watch(takeoverProvider(appointmentId)).value == null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(VisitTexts.treatments, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: AppSpacing.small),
        TreatmentList(
          value: ref.watch(provider),
          emptyTitle: VisitTexts.noTreatments,
          onRetry: () => ref.invalidate(provider),
          onLoadMore: () => ref.read(provider.notifier).loadMore(),
        ),
        if (actions.recordTreatment || canHandOver) ...[
          const SizedBox(height: AppSpacing.medium),
          Wrap(
            spacing: AppSpacing.small,
            runSpacing: AppSpacing.small,
            children: [
              if (actions.recordTreatment)
                FilledButton.tonalIcon(
                  onPressed: () => _add(context),
                  icon: const Icon(Icons.add_rounded),
                  label: const Text(VisitTexts.addTreatment),
                ),
              if (canHandOver)
                OutlinedButton.icon(
                  onPressed: () => _handOver(context),
                  icon: const Icon(Icons.swap_horiz_rounded),
                  label: const Text(VisitTexts.handOver),
                ),
            ],
          ),
        ],
      ],
    );
  }
}
