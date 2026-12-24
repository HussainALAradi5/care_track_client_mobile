import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../utilities/text/isolate.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/texts/my_visit_texts.dart';
import '../../../controllers/care/my_visit_treatments_controller.dart';
import '../../../controllers/care/patient_context_controller.dart';
import '../../../models/care/clinical_session.dart';
import '../../../utilities/time/dates.dart';
import '../../common/display/section_card.dart';
import 'detail_line.dart';
import 'treatment_list.dart';

/// What the patient reads of a finished visit: who, where, when, the doctor's summary and the treatments.
class MyVisitDetails extends ConsumerWidget {
  const MyVisitDetails({super.key, required this.session});

  final ClinicalSession session;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final treatments = myVisitTreatmentsProvider(session.id);
    final hospital = ref.watch(selectedHospitalProvider)?.name;
    final (from, to) = (session.startedAt, session.completedAt);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionCard(
          title: MyVisitTexts.summary,
          icon: Icons.description_rounded,
          children: [Text(isolate(session.summary ?? ''))],
        ),
        const SizedBox(height: AppSpacing.medium),
        SectionCard(
          title: MyVisitTexts.title,
          icon: Icons.medical_services_rounded,
          children: [
            DetailLine(label: MyVisitTexts.doctor, value: session.responsibleClinicianName),
            if (hospital != null) DetailLine(label: MyVisitTexts.hospital, value: hospital),
            if (session.roomName != null) DetailLine(label: MyVisitTexts.room, value: session.roomName!),
            if (from != null && to != null) DetailLine(label: MyVisitTexts.time, value: visitTime(from, to)),
          ],
        ),
        const SizedBox(height: AppSpacing.medium),
        SectionCard(
          title: MyVisitTexts.treatments,
          icon: Icons.healing_rounded,
          children: [
            TreatmentList(
              value: ref.watch(treatments),
              emptyTitle: MyVisitTexts.noTreatments,
              onRetry: () => ref.invalidate(treatments),
              onLoadMore: () => ref.read(treatments.notifier).loadMore(),
            ),
          ],
        ),
      ],
    );
  }
}
