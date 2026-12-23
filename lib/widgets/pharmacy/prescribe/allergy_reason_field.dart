import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/allergy_rules.dart';
import '../../../constants/texts/allergy_texts.dart';
import '../../../controllers/pharmacy/prescription_draft_controller.dart';
import '../../../models/pharmacy/prescription_draft_item.dart';
import '../../common/inputs/long_text_field.dart';

/// Why a medicine that matches an allergy is still needed. What is typed goes straight to the draft.
class AllergyReasonField extends ConsumerStatefulWidget {
  const AllergyReasonField({
    super.key,
    required this.appointmentId,
    required this.item,
    required this.shownIds,
    required this.isOutdated,
  });

  final String appointmentId;
  final PrescriptionDraftItem item;

  /// The matching allergies on screen, which a reason written now covers.
  final List<String> shownIds;

  /// Written before one of them was recorded.
  final bool isOutdated;

  @override
  ConsumerState<AllergyReasonField> createState() => _AllergyReasonFieldState();
}

class _AllergyReasonFieldState extends ConsumerState<AllergyReasonField> {
  late final _reason = TextEditingController(text: widget.item.allergyReason);

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  void _save(String reason) => ref
      .read(prescriptionDraftProvider(widget.appointmentId).notifier)
      .changeItem(widget.item.key, (item) => item.copyWith(allergyReason: reason, allergyIds: widget.shownIds));

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      LongTextField(
        controller: _reason,
        label: AllergyTexts.whyNeeded,
        helper: AllergyTexts.whyNeededHint,
        maxLength: AllergyRules.prescribeReasonMax,
        onChanged: _save,
      ),
      if (widget.isOutdated) ...[
        Semantics(
          liveRegion: true,
          child: Text(AllergyTexts.reasonOutdated, style: TextStyle(color: Theme.of(context).colorScheme.error)),
        ),
        TextButton.icon(
          onPressed: () => _save(_reason.text),
          icon: const Icon(Icons.check_rounded),
          label: const Text(AllergyTexts.reasonKeep),
        ),
      ],
    ],
  );
}
