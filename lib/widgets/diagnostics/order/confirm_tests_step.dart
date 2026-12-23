import 'package:flutter/material.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/texts/test_texts.dart';
import '../../../models/diagnostics/test_order_draft.dart';
import '../../care/visit/record_card.dart';

/// The last step: the whole list as it will be sent, with what the patient has to do before each test.
class ConfirmTestsStep extends StatelessWidget {
  const ConfirmTestsStep({super.key, required this.draft});

  /// Complete.
  final TestOrderDraft draft;

  @override
  Widget build(BuildContext context) => ListView(
    padding: AppSpacing.page,
    children: [
      Text(TestTexts.confirmTitle, style: Theme.of(context).textTheme.titleLarge),
      const Text(TestTexts.confirmHint),
      for (final item in draft.items)
        Padding(
          padding: const EdgeInsets.only(top: AppSpacing.medium),
          child: RecordCard(
            title: item.type.name,
            meta: '${TestTexts.kinds[item.type.kind]} · ${TestTexts.priorities[item.priority]}',
            lines: [
              switch (item.type.preparation) {
                final preparation? => TestTexts.preparationLine(preparation),
                null => TestTexts.noPreparation,
              },
            ],
          ),
        ),
      const SizedBox(height: AppSpacing.medium),
      Text(TestTexts.questionLine(draft.question.trim())),
    ],
  );
}
