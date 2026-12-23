import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/texts/allergy_texts.dart';
import '../../../constants/texts/history_texts.dart';
import '../../../constants/visit_styles.dart';
import '../../../controllers/care/family_history_controller.dart';
import '../../../controllers/care/medical_history_controller.dart';
import '../../../enums/care/history_kind.dart';
import '../../../models/care/family_history_entry.dart';
import '../../../models/care/medical_history_entry.dart';
import '../../../utilities/time/dates.dart';
import '../../common/display/section_card.dart';
import '../../common/feedback/app_snack.dart';
import '../../common/feedback/form_sheet.dart';
import '../../common/feedback/paged_list.dart';
import 'add_history_sheet.dart';
import 'allergies/allergy_history.dart';
import 'record_card.dart';

/// The patient's allergies, then their medical and family history at this hospital, newest first, with Add to history.
class HistorySection extends ConsumerWidget {
  const HistorySection({super.key, required this.patientId});

  final String patientId;

  Future<void> _add(BuildContext context) async {
    final sent = await showFormSheet(context, AddHistorySheet(patientId: patientId));
    if (sent && context.mounted) AppSnack.success(context, HistoryTexts.added);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final medical = medicalHistoryProvider(patientId);
    final family = familyHistoryProvider(patientId);
    final heading = Theme.of(context).textTheme.titleSmall;
    return SectionCard(
      title: HistoryTexts.section,
      icon: Icons.history_rounded,
      children: [
        Text(AllergyTexts.title, style: heading),
        const SizedBox(height: AppSpacing.small),
        AllergyHistory(patientId: patientId),
        const SizedBox(height: AppSpacing.medium),
        Text(HistoryTexts.headings[HistoryKind.medical]!, style: heading),
        const SizedBox(height: AppSpacing.small),
        PagedList<MedicalHistoryEntry>(
          value: ref.watch(medical),
          insideCard: true,
          idOf: (e) => e.id,
          emptyIcon: Icons.monitor_heart_outlined,
          emptyTitle: HistoryTexts.empty,
          onRetry: () => ref.invalidate(medical),
          onLoadMore: () => ref.read(medical.notifier).loadMore(),
          itemBuilder: (e) => RecordCard(
            title: e.condition,
            status: VisitStyles.history[e.status],
            meta: [
              if (e.onsetDate != null) HistoryTexts.since(longDate(e.onsetDate!)),
              HistoryTexts.recorded(longDate(e.createdAt)),
            ].join(' · '),
            lines: [?e.description],
          ),
        ),
        const SizedBox(height: AppSpacing.medium),
        Text(HistoryTexts.headings[HistoryKind.family]!, style: heading),
        const SizedBox(height: AppSpacing.small),
        PagedList<FamilyHistoryEntry>(
          value: ref.watch(family),
          insideCard: true,
          idOf: (e) => e.id,
          emptyIcon: Icons.family_restroom_rounded,
          emptyTitle: HistoryTexts.empty,
          onRetry: () => ref.invalidate(family),
          onLoadMore: () => ref.read(family.notifier).loadMore(),
          itemBuilder: (e) => RecordCard(
            title: e.condition,
            meta: [HistoryTexts.relatives[e.relativeType]!, HistoryTexts.reported(longDate(e.reportedAt))].join(' · '),
            lines: [?e.description],
          ),
        ),
        const SizedBox(height: AppSpacing.medium),
        FilledButton.tonalIcon(
          onPressed: () => _add(context),
          icon: const Icon(Icons.add_rounded),
          label: const Text(HistoryTexts.add),
        ),
      ],
    );
  }
}
