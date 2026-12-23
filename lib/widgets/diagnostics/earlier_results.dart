import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../../constants/texts/test_texts.dart';
import '../../models/diagnostics/test_result.dart';
import '../../utilities/files/files_of.dart';
import 'test_result_view.dart';

/// The versions a correction replaced, closed until somebody asks for them.
class EarlierResults extends StatefulWidget {
  const EarlierResults({super.key, required this.results, required this.pathOf});

  /// Newest first.
  final List<TestResult> results;
  final FilePath pathOf;

  @override
  State<EarlierResults> createState() => _EarlierResultsState();
}

class _EarlierResultsState extends State<EarlierResults> {
  var _open = false;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: AppSpacing.small,
    children: [
      Align(
        alignment: AlignmentDirectional.centerStart,
        child: TextButton.icon(
          onPressed: () => setState(() => _open = !_open),
          icon: Icon(_open ? Icons.expand_less_rounded : Icons.expand_more_rounded),
          label: Text(_open ? TestTexts.hideEarlier : TestTexts.showEarlier),
        ),
      ),
      if (_open)
        for (final result in widget.results) ...[
          Text(TestTexts.earlierNote, style: Theme.of(context).textTheme.titleSmall),
          TestResultView(result: result, pathOf: widget.pathOf),
        ],
    ],
  );
}
