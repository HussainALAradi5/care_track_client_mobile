import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/texts/visit_texts.dart';
import '../../../constants/visit_rules.dart';
import '../../../controllers/care/visit_controller.dart';
import '../../../controllers/care/visit_summary_draft_controller.dart';
import '../../common/feedback/form_sheet.dart';
import '../../common/inputs/long_text_field.dart';

/// Writes the summary and finishes the visit. What is typed is kept in memory, so closing the sheet loses nothing.
class FinishVisitSheet extends ConsumerStatefulWidget {
  const FinishVisitSheet({super.key, required this.appointmentId});

  final String appointmentId;

  @override
  ConsumerState<FinishVisitSheet> createState() => _FinishVisitSheetState();
}

class _FinishVisitSheetState extends ConsumerState<FinishVisitSheet> {
  late final _summary = TextEditingController(text: ref.read(visitSummaryDraftProvider(widget.appointmentId)));

  @override
  void dispose() {
    _summary.dispose();
    super.dispose();
  }

  Future<void> _finish() => ref.read(visitProvider(widget.appointmentId).notifier).finish(_summary.text);

  @override
  Widget build(BuildContext context) {
    final written = ref.watch(visitSummaryDraftProvider(widget.appointmentId)).trim().isNotEmpty;
    return FormSheet(
      title: VisitTexts.finishTitle,
      hint: VisitTexts.finishHint,
      submitLabel: VisitTexts.finish,
      submitIcon: Icons.task_alt_rounded,
      onSubmit: written ? _finish : null,
      children: [
        LongTextField(
          controller: _summary,
          label: VisitTexts.summary,
          maxLength: VisitRules.summaryMax,
          minLines: 5,
          maxLines: 12,
          onChanged: ref.read(visitSummaryDraftProvider(widget.appointmentId).notifier).set,
        ),
      ],
    );
  }
}
