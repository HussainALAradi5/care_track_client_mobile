import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/texts/takeover_texts.dart';
import '../../../constants/texts/visit_texts.dart';
import '../../../constants/visit_rules.dart';
import '../../../controllers/care/handover_candidates_controller.dart';
import '../../../controllers/care/takeover_controller.dart';
import '../../../controllers/care/visit_controller.dart';
import '../../../models/care/clinical_session.dart';
import '../../../models/care/handover_candidate.dart';
import '../../../utilities/http/refused_change.dart';
import '../../common/feedback/async_body.dart';
import '../../common/feedback/form_sheet.dart';
import '../../common/inputs/choice_card.dart';
import '../../common/inputs/long_text_field.dart';

/// Hands the open visit to a doctor in its room, or asks one who is free elsewhere, with a reason.
class HandoverSheet extends ConsumerStatefulWidget {
  const HandoverSheet({super.key, required this.appointmentId, required this.session, required this.onSent});

  final String appointmentId;
  final ClinicalSession session;

  /// Told the doctor who took over or was asked.
  final ValueChanged<HandoverCandidate> onSent;

  @override
  ConsumerState<HandoverSheet> createState() => _HandoverSheetState();
}

class _HandoverSheetState extends ConsumerState<HandoverSheet> {
  final _reason = TextEditingController();
  String? _chosenId;

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  /// A refusal may mean the doctor is no longer free, so the list is asked again.
  Future<void> _handOver(HandoverCandidate to) async {
    await reloadingWhenRefused(
      () => to.inRoom
          ? ref.read(visitProvider(widget.appointmentId).notifier).handOver(to.clinicianId, _reason.text)
          : ref.read(takeoverProvider(widget.appointmentId).notifier).ask(_session, to.clinicianId, _reason.text),
      () async {
        if (mounted) _refresh();
      },
    );
    widget.onSent(to);
  }

  /// The latest one, because a refusal reads the visit again.
  ClinicalSession get _session => ref.read(visitProvider(widget.appointmentId)).value?.session ?? widget.session;

  void _refresh() => ref.invalidate(handoverCandidatesProvider(widget.session.id));

  Widget _candidates(List<HandoverCandidate> candidates) {
    if (candidates.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(VisitTexts.noCandidates),
          TextButton.icon(
            onPressed: _refresh,
            icon: const Icon(Icons.refresh_rounded),
            label: const Text(VisitTexts.checkAgain),
          ),
        ],
      );
    }
    return Column(
      children: [
        for (final c in candidates)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.small),
            child: ChoiceCard(
              title: c.name,
              subtitle: c.inRoom ? TakeoverTexts.inRoom : TakeoverTexts.free,
              icon: Icons.person_rounded,
              selected: c.clinicianId == _chosenId,
              onTap: () => setState(() => _chosenId = c.clinicianId),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final candidates = ref.watch(handoverCandidatesProvider(widget.session.id));
    final chosen = candidates.value?.where((c) => c.clinicianId == _chosenId).firstOrNull;
    final complete = chosen != null && _reason.text.trim().isNotEmpty;
    return FormSheet(
      title: VisitTexts.handOverTitle,
      hint: VisitTexts.handOverHint,
      submitLabel: chosen?.inRoom ?? true ? VisitTexts.handOver : TakeoverTexts.ask,
      submitIcon: Icons.swap_horiz_rounded,
      onSubmit: complete ? () => _handOver(chosen) : null,
      children: [
        AsyncBody(value: candidates, skeletonRows: 1, onRetry: _refresh, data: _candidates),
        LongTextField(
          controller: _reason,
          label: VisitTexts.reason,
          maxLength: VisitRules.handoverReasonMax,
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }
}
