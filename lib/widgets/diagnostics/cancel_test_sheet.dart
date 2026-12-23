import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/test_rules.dart';
import '../../constants/texts/test_texts.dart';
import '../../controllers/diagnostics/visit_tests_controller.dart';
import '../../models/diagnostics/test_order.dart';
import '../common/feedback/form_sheet.dart';
import '../common/inputs/long_text_field.dart';

/// Takes a test back, with the reason its care team will read.
class CancelTestSheet extends ConsumerStatefulWidget {
  const CancelTestSheet({super.key, required this.order});

  final TestOrder order;

  @override
  ConsumerState<CancelTestSheet> createState() => _CancelTestSheetState();
}

class _CancelTestSheetState extends ConsumerState<CancelTestSheet> {
  final _reason = TextEditingController();

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  Future<void> _cancel() =>
      ref.read(visitTestsProvider(widget.order.sessionId).notifier).cancel(widget.order.id, _reason.text);

  @override
  Widget build(BuildContext context) => FormSheet(
    title: TestTexts.cancelTitle(widget.order.testName),
    hint: TestTexts.cancelHint,
    submitLabel: TestTexts.cancel,
    submitIcon: Icons.block_rounded,
    onSubmit: _reason.text.trim().isEmpty ? null : _cancel,
    children: [
      LongTextField(
        controller: _reason,
        label: TestTexts.reason,
        maxLength: TestRules.cancelReasonMax,
        onChanged: (_) => setState(() {}),
      ),
    ],
  );
}
