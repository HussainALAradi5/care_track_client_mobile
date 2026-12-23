import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/texts/common_texts.dart';
import '../../../constants/texts/prescription_texts.dart';
import '../../../controllers/care/visit_controller.dart';
import '../../../controllers/pharmacy/prescription_draft_controller.dart';
import '../../../models/pharmacy/prescription_draft.dart';
import '../../common/buttons/app_button.dart';
import '../../common/feedback/app_snack.dart';
import '../../common/feedback/form_error.dart';
import 'prescribe_confirm_step.dart';
import 'prescribe_medicines_step.dart';

/// Opens Prescribe over the whole screen, and says so on the visit once it is saved.
Future<void> openPrescribeForm(BuildContext context, {required String appointmentId, required String patientId}) async {
  final form = PrescribeForm(appointmentId: appointmentId, patientId: patientId);
  final sent = await Navigator.of(
    context,
    rootNavigator: true,
  ).push<bool>(MaterialPageRoute(fullscreenDialog: true, builder: (_) => form));
  if ((sent ?? false) && context.mounted) AppSnack.success(context, PrescriptionTexts.prescribed);
}

/// Writes a prescription in two steps: the medicines, then the whole list to confirm. A refusal shows above the button
/// and everything typed stays.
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

  PrescriptionDraftController get _draft => ref.read(prescriptionDraftProvider(widget.appointmentId).notifier);

  void _goTo(PrescriptionDraft? confirming) {
    FocusScope.of(context).unfocus();
    setState(() {
      _confirming = confirming;
      _error = null;
    });
  }

  Future<void> _send() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await _draft.send(_confirming!);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _sent() {
    if (ModalRoute.of(context)?.isCurrent ?? false) Navigator.pop(context, true);
  }

  /// Back leaves the last step first, and nothing while the list is being sent.
  void _onPop(bool didPop) {
    if (didPop) {
      _draft.leaveForm();
    } else if (!_busy) {
      _goTo(null);
    }
  }

  List<Widget> _actions(PrescriptionDraft draft) {
    final confirming = _confirming;
    if (confirming == null) {
      return [
        FilledButton(
          onPressed: draft.isComplete ? () => _goTo(draft) : null,
          child: const Text(PrescriptionTexts.checkList),
        ),
      ];
    }
    return [
      if (_error != null) FormError(error: _error!),
      AppButton(
        label: PrescriptionTexts.prescribe,
        icon: Icons.check_rounded,
        expand: true,
        onPressed: _send,
        onDone: _sent,
        onError: (error) {
          if (mounted) setState(() => _error = error);
        },
      ),
      TextButton(onPressed: _busy ? null : () => _goTo(null), child: const Text(PrescriptionTexts.change)),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final draft = ref.watch(prescriptionDraftProvider(widget.appointmentId));
    // Keeps the visit loaded behind the form: a refusal reads it again and the next try sends its latest version.
    ref.watch(visitProvider(widget.appointmentId));
    final confirming = _confirming;
    return PopScope<bool>(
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
                    : PrescribeConfirmStep(draft: confirming),
              ),
              Padding(
                padding: AppSpacing.card,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: AppSpacing.small,
                  children: _actions(draft),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
