import 'package:flutter/material.dart';

import '../enums/diagnostics/test_order_status.dart';
import '../enums/diagnostics/test_result_state.dart';
import '../enums/diagnostics/value_comparison.dart';
import '../enums/ui/status_tone.dart';
import '../models/diagnostics/test_order.dart';
import '../models/ui/status_style.dart';
import 'texts/test_texts.dart';

/// How tests, results and compared values read and look. A value inside its range is information, never "good".
class TestStyles {
  const TestStyles._();

  static const urgent = StatusStyle(label: 'Urgent', tone: StatusTone.danger, icon: Icons.priority_high_rounded);
  static const urgentResult = StatusStyle(
    label: TestTexts.urgentResult,
    tone: StatusTone.danger,
    icon: Icons.priority_high_rounded,
  );

  static const comparison = <ValueComparison, StatusStyle>{
    ValueComparison.below: StatusStyle(
      label: 'Below the range',
      tone: StatusTone.warning,
      icon: Icons.arrow_downward_rounded,
    ),
    ValueComparison.inside: StatusStyle(label: 'Inside the range', tone: StatusTone.info, icon: Icons.check_rounded),
    ValueComparison.above: StatusStyle(
      label: 'Above the range',
      tone: StatusTone.warning,
      icon: Icons.arrow_upward_rounded,
    ),
    ValueComparison.notCompared: StatusStyle(
      label: 'Not compared',
      tone: StatusTone.neutral,
      icon: Icons.remove_rounded,
    ),
  };

  static const _staff = <TestOrderStatus, StatusStyle>{
    TestOrderStatus.ordered: StatusStyle(label: 'Ordered', tone: StatusTone.info, icon: Icons.hourglass_top_rounded),
    TestOrderStatus.started: StatusStyle(label: 'Started', tone: StatusTone.info, icon: Icons.play_arrow_rounded),
    TestOrderStatus.resulted: StatusStyle(label: 'Result sent', tone: StatusTone.success, icon: Icons.task_alt_rounded),
    TestOrderStatus.stopped: StatusStyle(label: 'Stopped', tone: StatusTone.danger, icon: Icons.block_rounded),
    TestOrderStatus.cancelled: StatusStyle(label: 'Cancelled', tone: StatusTone.neutral, icon: Icons.cancel_rounded),
  };

  static const _waiting = StatusStyle(
    label: 'Waiting for your doctor',
    tone: StatusTone.info,
    icon: Icons.hourglass_top_rounded,
  );

  static const _patient = <TestOrderStatus, StatusStyle>{
    TestOrderStatus.ordered: StatusStyle(label: 'To be done', tone: StatusTone.info, icon: Icons.event_rounded),
    TestOrderStatus.started: StatusStyle(label: 'Being done', tone: StatusTone.info, icon: Icons.hourglass_top_rounded),
    TestOrderStatus.resulted: _waiting,
    TestOrderStatus.stopped: StatusStyle(label: 'Not done', tone: StatusTone.neutral, icon: Icons.block_rounded),
    TestOrderStatus.cancelled: StatusStyle(label: 'Cancelled', tone: StatusTone.neutral, icon: Icons.cancel_rounded),
  };

  /// For the care team.
  static StatusStyle forStaff(TestOrder order) => switch (order.resultState) {
    TestResultState.none => _staff[order.status]!,
    TestResultState.waitingForReview => const StatusStyle(
      label: 'To review',
      tone: StatusTone.warning,
      icon: Icons.rate_review_rounded,
    ),
    TestResultState.correcting => const StatusStyle(
      label: 'Corrected, to review',
      tone: StatusTone.warning,
      icon: Icons.rate_review_rounded,
    ),
    TestResultState.reviewed => const StatusStyle(
      label: 'Reviewed',
      tone: StatusTone.success,
      icon: Icons.task_alt_rounded,
    ),
  };

  /// For the patient, who is told to wait until a doctor reviewed the result.
  static StatusStyle forPatient(TestOrder order) => switch (order.resultState) {
    TestResultState.none => _patient[order.status]!,
    TestResultState.waitingForReview => _waiting,
    TestResultState.correcting => const StatusStyle(
      label: 'Being corrected',
      tone: StatusTone.info,
      icon: Icons.edit_rounded,
    ),
    TestResultState.reviewed => const StatusStyle(
      label: 'Result ready',
      tone: StatusTone.success,
      icon: Icons.task_alt_rounded,
    ),
  };
}
