import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/error_codes.dart';
import '../../../constants/texts/common_texts.dart';
import '../../../constants/texts/prescription_texts.dart';
import '../../../controllers/care/patient_allergies_controller.dart';
import '../../../controllers/care/visit_controller.dart';
import '../../../controllers/pharmacy/prescription_check_controller.dart';
import '../../../controllers/pharmacy/prescription_draft_controller.dart';
import '../../../models/pharmacy/prescription_check.dart';
import '../../../models/pharmacy/prescription_draft.dart';
import '../../../utilities/http/error_message.dart';
import '../../common/buttons/app_button.dart';
import '../../common/feedback/app_snack.dart';
import '../../common/feedback/form_error.dart';
import 'allergy_gate.dart';
import 'prescribe_confirm_step.dart';
import 'prescribe_medicines_step.dart';

/// Opens Prescribe over the whole screen, and says so on the visit once it is saved. The allergies are read again: a
/// colleague may have recorded one since the visit was opened.
Future<void> openPrescribeForm(BuildContext context, {required String appointmentId, required String patientId}) async {
  ProviderScope.containerOf(context, listen: false).invalidate(patientAllergiesProvider(patientId));
  final form = PrescribeForm(appointmentId: appointmentId, patientId: patientId);
  final saved = await Navigator.of(
    context,
    rootNavigator: true,
  ).push<String>(MaterialPageRoute(fullscreenDialog: true, builder: (_) => form));
  if (saved != null && context.mounted) AppSnack.success(context, saved);
}

/// Writes a prescription in two steps: the medicines, then the whole list to confirm. Neither goes on before every
/// medicine is compared with the patient's allergies. A refusal shows above the button and everything typed stays.
class PrescribeForm extends ConsumerStatefulWidget {
  const PrescribeForm({super.key, required this.appointmentId, required this.patientId});

  final String appointmentId;
  final String patientId;

  @override
  ConsumerState<PrescribeForm> createState() => _PrescribeFormState();
}

class _PrescribeFormState extends ConsumerState<PrescribeForm> {
  /// The list being confirmed, exactly as it will be sent; null while it is still being written.
  PrescriptionDraft? _confirming;
  var _busy = false;
  Object? _error;

  /// What the saved list was checked with. The draft is empty by then, so this shows until the form closes.
  PrescriptionCheck? _savedWith;

  PrescriptionDraftController get _draft => ref.read(prescriptionDraftProvider(widget.appointmentId).notifier);

  void _goTo(PrescriptionDraft? confirming) {
    FocusScope.of(context).unfocus();
    setState(() {
      _confirming = confirming;
      _error = null;
    });
  }

  Future<void> _send(PrescriptionCheck check) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await _draft.send(_confirming!);
      _savedWith = check;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _sent() {
    if (!(ModalRoute.of(context)?.isCurrent ?? false)) return;
    final needsPaper = _confirming?.needsPaper ?? false;
    Navigator.pop(context, needsPaper ? PrescriptionTexts.prescribedWithPaper : PrescriptionTexts.prescribed);
  }

  /// Back leaves the last step first, and nothing while the list is being sent.
  void _onPop(bool didPop) {
    if (didPop) {
      _draft.leaveForm();
    } else if (!_busy) {
      _goTo(null);
    }
  }

  /// An allergy recorded meanwhile leads back to the medicines, where the new match asks for its reason.
  void _refused(Object error) {
    if (!mounted) return;
    setState(() {
      _error = error;
      if (apiErrorCodeOf(error) == ErrorCodes.prescriptionAllergy) _confirming = null;
    });
  }

  List<Widget> _actions(PrescriptionDraft draft, PrescriptionCheck check) {
    final confirming = _confirming;
    if (confirming == null) {
      return [
        if (_error != null) FormError(error: _error!),
        AllergyGate(patientId: widget.patientId, check: check, draft: draft),
        FilledButton(
          onPressed: draft.isComplete && check.allows(draft) ? () => _goTo(draft.keepingReasons(check.isMatch)) : null,
          child: const Text(PrescriptionTexts.checkList),
        ),
      ];
    }
    return [
      if (_error != null) FormError(error: _error!),
      AllergyGate(patientId: widget.patientId, check: check, draft: confirming),
      AppButton(
        label: PrescriptionTexts.prescribe,
        icon: Icons.check_rounded,
        expand: true,
        onPressed: check.allows(confirming) ? () => _send(check) : null,
        onDone: _sent,
        onError: _refused,
      ),
      TextButton(onPressed: _busy ? null : () => _goTo(null), child: const Text(PrescriptionTexts.change)),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final draft = ref.watch(prescriptionDraftProvider(widget.appointmentId));
    final current = ref.watch(prescriptionCheckProvider(widget.appointmentId));
    final check = _savedWith ?? current;
    // Keeps the visit loaded behind the form: a refusal reads it again and the next try sends its latest version.
    ref.watch(visitProvider(widget.appointmentId));
    final confirming = _confirming;
    return PopScope<String>(
      canPop: !_busy && confirming == null,
      onPopInvokedWithResult: (didPop, _) => _onPop(didPop),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: CommonTexts.close,
            onPressed: _busy ? null : () => Navigator.pop(context),
            icon: const Icon(Icons.close_rounded),
          ),
          title: const Text(PrescriptionTexts.prescribe),
        ),
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: confirming == null
                    ? PrescribeMedicinesStep(appointmentId: widget.appointmentId, patientId: widget.patientId)
                    : PrescribeConfirmStep(draft: confirming, check: check),
              ),
              Padding(
                padding: AppSpacing.card,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: AppSpacing.small,
                  children: _actions(draft, check),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
