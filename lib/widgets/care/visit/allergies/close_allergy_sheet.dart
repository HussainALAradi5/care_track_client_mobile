import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../constants/allergy_rules.dart';
import '../../../../constants/texts/allergy_texts.dart';
import '../../../../controllers/care/patient_allergies_controller.dart';
import '../../../../models/care/allergy.dart';
import '../../../common/feedback/form_sheet.dart';
import '../../../common/inputs/long_text_field.dart';

/// Closes an allergy that was wrong or is over, with the reason the care team will read.
class CloseAllergySheet extends ConsumerStatefulWidget {
  const CloseAllergySheet({super.key, required this.patientId, required this.allergy});

  final String patientId;
  final Allergy allergy;

  @override
  ConsumerState<CloseAllergySheet> createState() => _CloseAllergySheetState();
}

class _CloseAllergySheetState extends ConsumerState<CloseAllergySheet> {
  final _reason = TextEditingController();

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  Future<void> _close() =>
      ref.read(patientAllergiesProvider(widget.patientId).notifier).close(widget.allergy.id, _reason.text);

  @override
  Widget build(BuildContext context) => FormSheet(
    title: widget.allergy.name,
    hint: AllergyTexts.closeHint,
    submitLabel: AllergyTexts.close,
    submitIcon: Icons.block_rounded,
    onSubmit: _reason.text.trim().isEmpty ? null : _close,
    children: [
      LongTextField(
        controller: _reason,
        label: AllergyTexts.reason,
        maxLength: AllergyRules.closeReasonMax,
        onChanged: (_) => setState(() {}),
      ),
    ],
  );
}
