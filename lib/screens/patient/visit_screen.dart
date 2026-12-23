import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../constants/app_spacing.dart';
import '../../constants/route_paths.dart';
import '../../constants/texts/my_visit_texts.dart';
import '../../constants/texts/prescription_texts.dart';
import '../../controllers/care/my_allergies_controller.dart';
import '../../controllers/care/my_visit_controller.dart';
import '../../controllers/care/my_visit_treatments_controller.dart';
import '../../widgets/care/visit/allergies/my_allergies.dart';
import '../../widgets/care/visit/my_visit_details.dart';
import '../../widgets/common/feedback/app_snack.dart';
import '../../widgets/common/feedback/async_body.dart';
import '../../widgets/common/feedback/empty_state.dart';
import '../../widgets/layout/patient_page.dart';

/// The patient reads what happened at one of their visits.
class MyVisitScreen extends ConsumerWidget {
  const MyVisitScreen({super.key, required this.appointmentId});

  final String appointmentId;

  Future<void> _refresh(BuildContext context, WidgetRef ref) async {
    try {
      ref.invalidate(myAllergiesProvider);
      ref.invalidate(myVisitTreatmentsProvider);
      ref.invalidate(myVisitProvider(appointmentId));
      await ref.read(myVisitProvider(appointmentId).future);
    } catch (error) {
      if (context.mounted) AppSnack.error(context, error);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => PatientPage(
    title: MyVisitTexts.title,
    onRefresh: () => _refresh(context, ref),
    child: AsyncBody(
      value: ref.watch(myVisitProvider(appointmentId)),
      onRetry: () => ref.invalidate(myVisitProvider(appointmentId)),
      data: (session) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (session == null)
            const EmptyState(icon: Icons.event_rounded, title: MyVisitTexts.notStarted)
          else if (session.isFinished)
            MyVisitDetails(session: session)
          else
            const EmptyState(icon: Icons.medical_services_rounded, title: MyVisitTexts.inProgress),
          const SizedBox(height: AppSpacing.medium),
          const MyAllergies(),
          const SizedBox(height: AppSpacing.medium),
          if (session?.isFinished ?? false) ...[
            OutlinedButton.icon(
              onPressed: () => context.go(RoutePaths.prescriptions),
              icon: const Icon(Icons.medication_outlined),
              label: const Text(PrescriptionTexts.openMine),
            ),
            const SizedBox(height: AppSpacing.small),
          ],
          OutlinedButton.icon(
            onPressed: () => context.go(RoutePaths.documents),
            icon: const Icon(Icons.folder_open_rounded),
            label: const Text(MyVisitTexts.openDocuments),
          ),
        ],
      ),
    ),
  );
}
