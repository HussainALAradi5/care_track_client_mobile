import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/test_rules.dart';
import '../../constants/texts/test_texts.dart';
import '../../controllers/diagnostics/test_order_controller.dart';
import '../../controllers/diagnostics/test_review_note_controller.dart';
import '../../models/diagnostics/test_order.dart';
import '../../utilities/files/files_of.dart';
import '../common/feedback/app_snack.dart';
import '../common/feedback/async_body.dart';
import '../common/feedback/form_sheet.dart';
import '../common/inputs/long_text_field.dart';
import 'test_result_view.dart';

/// Opens the review of one result, and says so once it is saved.
Future<void> reviewResult(BuildContext context, TestOrderKey test) async {
  final sent = await showFormSheet(context, ReviewResultSheet(test: test));
  if (sent && context.mounted) AppSnack.success(context, TestTexts.reviewed);
}

/// Marks a result as read, with a note for the patient. It shows the version being reviewed, so after a refusal the
/// doctor sees the latest one here before trying again; the note stays, and waits until they say they read the new version.
class ReviewResultSheet extends ConsumerStatefulWidget {
  const ReviewResultSheet({super.key, required this.test});

  final TestOrderKey test;

  @override
  ConsumerState<ReviewResultSheet> createState() => _ReviewResultSheetState();
}

class _ReviewResultSheetState extends ConsumerState<ReviewResultSheet> {
  late final _note = TextEditingController(text: ref.read(testReviewNoteProvider(widget.test.orderId)).text);

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _review(TestOrder read) => ref.read(testOrderProvider(widget.test).notifier).review(read, _note.text);

  Widget _shown(TestOrder order) {
    final latest = order.latest;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(order.testName, style: Theme.of(context).textTheme.titleMedium),
        if (latest != null) TestResultView(result: latest, pathOf: staffFilePath(order)),
        if (!order.needsReview) const Text(TestTexts.nothingToReviewHere),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = testOrderProvider(widget.test);
    final loaded = ref.watch(provider);
    final order = loaded.value;
    final notes = testReviewNoteProvider(widget.test.orderId);
    final version = order?.latest?.version;
    final needsReview = order != null && order.needsReview;
    final isOutdated = needsReview && ref.watch(notes).isOutdated(version);
    return FormSheet(
      title: TestTexts.review,
      submitLabel: TestTexts.reviewDone,
      submitIcon: Icons.check_rounded,
      onSubmit: needsReview && !isOutdated ? () => _review(order) : null,
      children: [
        AsyncBody<TestOrder>(value: loaded, onRetry: () => ref.invalidate(provider), data: _shown),
        LongTextField(
          controller: _note,
          label: TestTexts.noteForPatient,
          helper: TestTexts.noteHint,
          maxLength: TestRules.reviewNoteMax,
          onChanged: (text) => ref.read(notes.notifier).write(text, shown: version),
        ),
        if (isOutdated) ...[
          Semantics(
            liveRegion: true,
            child: Text(TestTexts.noteOutdated, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ),
          OutlinedButton.icon(
            onPressed: () => ref.read(notes.notifier).readAgain(version),
            icon: const Icon(Icons.done_rounded),
            label: const Text(TestTexts.readAgain),
          ),
        ],
      ],
    );
  }
}
