import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/texts/common_texts.dart';
import '../../../constants/texts/test_texts.dart';
import '../../../controllers/care/visit_controller.dart';
import '../../../controllers/diagnostics/test_order_draft_controller.dart';
import '../../../models/diagnostics/test_order_draft.dart';
import '../../common/buttons/app_button.dart';
import '../../common/feedback/app_snack.dart';
import '../../common/feedback/form_error.dart';
import 'choose_tests_step.dart';
import 'confirm_tests_step.dart';

/// Opens Order tests over the whole screen, and says so on the visit once it is saved.
Future<void> openOrderTestsForm(BuildContext context, {required String appointmentId}) async {
  final sent = await Navigator.of(
    context,
    rootNavigator: true,
  ).push<bool>(MaterialPageRoute(fullscreenDialog: true, builder: (_) => OrderTestsForm(appointmentId: appointmentId)));
  if ((sent ?? false) && context.mounted) AppSnack.success(context, TestTexts.ordered);
}

/// Orders tests in two steps: the tests with their question, then the whole list to confirm. A refusal shows above the
/// button and everything chosen stays.
class OrderTestsForm extends ConsumerStatefulWidget {
  const OrderTestsForm({super.key, required this.appointmentId});

  final String appointmentId;

  @override
  ConsumerState<OrderTestsForm> createState() => _OrderTestsFormState();
}

class _OrderTestsFormState extends ConsumerState<OrderTestsForm> {
  /// The list being confirmed, exactly as it will be sent; null while it is still being written.
  TestOrderDraft? _confirming;

  /// From sending until the form closes; only a refusal ends it, so Back can't skip the confirmation.
  var _busy = false;
  Object? _error;

  TestOrderDraftController get _draft => ref.read(testOrderDraftProvider(widget.appointmentId).notifier);

  void _goTo(TestOrderDraft? confirming) {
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
    await _draft.send(_confirming!);
  }

  void _sent() {
    if (ModalRoute.of(context)?.isCurrent ?? false) Navigator.pop(context, true);
  }

  void _refused(Object error) {
    if (!mounted) return;
    setState(() {
      _busy = false;
      _error = error;
    });
  }

  /// Back leaves the last step first, and nothing while the list is being sent.
  void _onPop(bool didPop) {
    if (didPop) {
      _draft.leaveForm();
    } else if (!_busy) {
      _goTo(null);
    }
  }

  List<Widget> _actions(TestOrderDraft draft) => [
    if (_error != null) FormError(error: _error!),
    if (_confirming == null)
      FilledButton(onPressed: draft.isComplete ? () => _goTo(draft) : null, child: const Text(TestTexts.checkList))
    else ...[
      AppButton(
        label: TestTexts.order,
        icon: Icons.check_rounded,
        expand: true,
        onPressed: _send,
        onDone: _sent,
        onError: _refused,
      ),
      TextButton(onPressed: _busy ? null : () => _goTo(null), child: const Text(TestTexts.change)),
    ],
  ];

  @override
  Widget build(BuildContext context) {
    final draft = ref.watch(testOrderDraftProvider(widget.appointmentId));
    // Keeps the visit loaded behind the form, which a refusal reads again.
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
          title: const Text(TestTexts.order),
        ),
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: confirming == null
                    ? ChooseTestsStep(appointmentId: widget.appointmentId)
                    : ConfirmTestsStep(draft: confirming),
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
