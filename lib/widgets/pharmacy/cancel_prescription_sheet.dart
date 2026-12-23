import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/prescription_rules.dart';
import '../../constants/texts/prescription_texts.dart';
import '../../controllers/pharmacy/visit_prescriptions_controller.dart';
import '../common/feedback/form_sheet.dart';
import '../common/inputs/long_text_field.dart';

/// Takes a prescription back, with the reason its care team will read.
class CancelPrescriptionSheet extends ConsumerStatefulWidget {
  const CancelPrescriptionSheet({super.key, required this.sessionId, required this.prescriptionId});

  final String sessionId;
  final String prescriptionId;

  @override
  ConsumerState<CancelPrescriptionSheet> createState() => _CancelPrescriptionSheetState();
}

class _CancelPrescriptionSheetState extends ConsumerState<CancelPrescriptionSheet> {
  final _reason = TextEditingController();

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  Future<void> _cancel() =>
      ref.read(visitPrescriptionsProvider(widget.sessionId).notifier).cancel(widget.prescriptionId, _reason.text);

  @override
  Widget build(BuildContext context) => FormSheet(
    title: PrescriptionTexts.cancelTitle,
    hint: PrescriptionTexts.cancelHint,
    submitLabel: PrescriptionTexts.cancel,
    submitIcon: Icons.block_rounded,
    onSubmit: _reason.text.trim().isEmpty ? null : _cancel,
    children: [
      LongTextField(
        controller: _reason,
        label: PrescriptionTexts.reason,
        maxLength: PrescriptionRules.cancelReasonMax,
        onChanged: (_) => setState(() {}),
      ),
    ],
  );
}
