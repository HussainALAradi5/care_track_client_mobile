import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../../constants/file_styles.dart';
import '../../constants/test_styles.dart';
import '../../constants/texts/test_texts.dart';
import '../../models/diagnostics/test_result.dart';
import '../../utilities/files/files_of.dart';
import '../../utilities/time/dates.dart';
import '../care/visit/detail_line.dart';
import '../common/status/status_chip.dart';
import '../files/stored_files.dart';
import 'result_value_row.dart';

/// One version of a result: who sent it, its values or findings with the pictures, and what the doctor who reviewed it wrote.
class TestResultView extends StatelessWidget {
  const TestResultView({super.key, required this.result, required this.pathOf});

  final TestResult result;

  /// Where this reader opens the files.
  final FilePath pathOf;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final quiet = theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.small,
      children: [
        if (result.isUrgent) const StatusChip(status: TestStyles.urgentResult),
        Text(TestTexts.sentBy(result.sentByName, shortDateTime(result.sentAt)), style: quiet),
        if (result.correctionReason case final reason?) Text(TestTexts.correctedBecause(reason)),
        for (final value in result.values) ResultValueRow(value: value),
        if (result.findings case final findings?) DetailLine(label: TestTexts.findings, value: findings),
        if (result.conclusion case final conclusion?) DetailLine(label: TestTexts.conclusion, value: conclusion),
        if (result.files.isNotEmpty)
          StoredFiles(files: filesOfResult(result, pathOf), pictureSize: FileStyles.resultPicture),
        if (result.reviewedAt case final reviewedAt?)
          Text(TestTexts.reviewedBy(result.reviewedByName ?? '', shortDateTime(reviewedAt)), style: quiet),
        if (result.reviewNote case final note?) DetailLine(label: TestTexts.doctorsNote, value: note),
      ],
    );
  }
}
