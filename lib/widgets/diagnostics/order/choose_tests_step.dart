import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/test_rules.dart';
import '../../../constants/texts/test_texts.dart';
import '../../../controllers/diagnostics/test_order_draft_controller.dart';
import '../../../controllers/diagnostics/test_type_search.dart';
import '../../../models/diagnostics/test_type_option.dart';
import '../../common/inputs/long_text_field.dart';
import '../../common/inputs/search_select_sheet.dart';
import 'ordered_test_card.dart';

/// The first step: the tests, up to the server's limit, and the question they should answer. What is typed goes
/// straight to the draft.
class ChooseTestsStep extends ConsumerStatefulWidget {
  const ChooseTestsStep({super.key, required this.appointmentId});

  final String appointmentId;

  @override
  ConsumerState<ChooseTestsStep> createState() => _ChooseTestsStepState();
}

class _ChooseTestsStepState extends ConsumerState<ChooseTestsStep> {
  late final _question = TextEditingController(text: ref.read(testOrderDraftProvider(widget.appointmentId)).question);
  var _repeated = false;

  TestOrderDraftController get _draft => ref.read(testOrderDraftProvider(widget.appointmentId).notifier);

  @override
  void dispose() {
    _question.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    setState(() => _repeated = false);
    final picked = await showSearchSelectSheet(
      context,
      title: TestTexts.pickTest,
      load: ref.read(testTypeSearchProvider),
    );
    if (!mounted || picked is! TestTypeOption) return;
    final added = _draft.add(picked.type);
    setState(() => _repeated = !added);
  }

  void _remove(String typeId) {
    _draft.remove(typeId);
    setState(() => _repeated = false);
  }

  @override
  Widget build(BuildContext context) {
    final draft = ref.watch(testOrderDraftProvider(widget.appointmentId));
    final theme = Theme.of(context);
    return ListView(
      padding: AppSpacing.page,
      children: [
        for (final (index, item) in draft.items.indexed)
          Padding(
            key: ValueKey(item.type.id),
            padding: const EdgeInsets.only(bottom: AppSpacing.medium),
            child: OrderedTestCard(
              item: item,
              number: index + 1,
              onPriority: (priority) => _draft.setPriority(item.type.id, priority),
              onRemove: () => _remove(item.type.id),
            ),
          ),
        if (_repeated)
          Text(TestTexts.alreadyOnList, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.error)),
        if (draft.canAdd)
          OutlinedButton.icon(
            onPressed: _add,
            icon: const Icon(Icons.add_rounded),
            label: Text(draft.items.isEmpty ? TestTexts.addTest : TestTexts.addAnother),
          ),
        const SizedBox(height: AppSpacing.large),
        LongTextField(
          controller: _question,
          label: TestTexts.question,
          helper: TestTexts.questionHint,
          maxLength: TestRules.questionMax,
          onChanged: _draft.setQuestion,
        ),
      ],
    );
  }
}
