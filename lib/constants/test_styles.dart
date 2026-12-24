import '../l10n/texts.dart';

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

  static StatusStyle get urgent =>
      StatusStyle(label: texts.testStylesUrgent, tone: StatusTone.danger, icon: Icons.priority_high_rounded);
  static StatusStyle get urgentResult =>
      StatusStyle(label: TestTexts.urgentResult, tone: StatusTone.danger, icon: Icons.priority_high_rounded);

  static Map<ValueComparison, StatusStyle> get comparison => {
    ValueComparison.below: StatusStyle(
      label: texts.testStylesComparisonBelow,
      tone: StatusTone.warning,
      icon: Icons.arrow_downward_rounded,
    ),
    ValueComparison.inside: StatusStyle(
      label: texts.testStylesComparisonInside,
      tone: StatusTone.info,
      icon: Icons.check_rounded,
    ),
    ValueComparison.above: StatusStyle(
      label: texts.testStylesComparisonAbove,
      tone: StatusTone.warning,
      icon: Icons.arrow_upward_rounded,
    ),
    ValueComparison.notCompared: StatusStyle(
      label: texts.testStylesComparisonNotCompared,
      tone: StatusTone.neutral,
      icon: Icons.remove_rounded,
    ),
  };

  static Map<TestOrderStatus, StatusStyle> get _staff => {
    TestOrderStatus.ordered: StatusStyle(
      label: texts.testStylesStaffOrdered,
      tone: StatusTone.info,
      icon: Icons.hourglass_top_rounded,
    ),
    TestOrderStatus.started: StatusStyle(
      label: texts.testStylesStaffStarted,
      tone: StatusTone.info,
      icon: Icons.play_arrow_rounded,
    ),
    TestOrderStatus.resulted: StatusStyle(
      label: texts.testStylesStaffResulted,
      tone: StatusTone.success,
      icon: Icons.task_alt_rounded,
    ),
    TestOrderStatus.stopped: StatusStyle(
      label: texts.testStylesStaffStopped,
      tone: StatusTone.danger,
      icon: Icons.block_rounded,
    ),
    TestOrderStatus.cancelled: StatusStyle(
      label: texts.testStylesStaffCancelled,
      tone: StatusTone.neutral,
      icon: Icons.cancel_rounded,
    ),
  };

  static StatusStyle get _waiting =>
      StatusStyle(label: texts.testStylesWaiting, tone: StatusTone.info, icon: Icons.hourglass_top_rounded);

  static Map<TestOrderStatus, StatusStyle> get _patient => {
    TestOrderStatus.ordered: StatusStyle(
      label: texts.testStylesPatientOrdered,
      tone: StatusTone.info,
      icon: Icons.event_rounded,
    ),
    TestOrderStatus.started: StatusStyle(
      label: texts.testStylesPatientStarted,
      tone: StatusTone.info,
      icon: Icons.hourglass_top_rounded,
    ),
    TestOrderStatus.resulted: _waiting,
    TestOrderStatus.stopped: StatusStyle(
      label: texts.testStylesPatientStopped,
      tone: StatusTone.neutral,
      icon: Icons.block_rounded,
    ),
    TestOrderStatus.cancelled: StatusStyle(
      label: texts.testStylesPatientCancelled,
      tone: StatusTone.neutral,
      icon: Icons.cancel_rounded,
    ),
  };

  /// For the care team.
  static StatusStyle forStaff(TestOrder order) => switch (order.resultState) {
    TestResultState.none => _staff[order.status]!,
    TestResultState.waitingForReview => StatusStyle(
      label: texts.testStylesForStaffWaitingForReview,
      tone: StatusTone.warning,
      icon: Icons.rate_review_rounded,
    ),
    TestResultState.correcting => StatusStyle(
      label: texts.testStylesForStaffCorrecting,
      tone: StatusTone.warning,
      icon: Icons.rate_review_rounded,
    ),
    TestResultState.reviewed => StatusStyle(
      label: texts.testStylesForStaffReviewed,
      tone: StatusTone.success,
      icon: Icons.task_alt_rounded,
    ),
  };

  /// For the patient, who is told to wait until a doctor reviewed the result.
  static StatusStyle forPatient(TestOrder order) => switch (order.resultState) {
    TestResultState.none => _patient[order.status]!,
    TestResultState.waitingForReview => _waiting,
    TestResultState.correcting => StatusStyle(
      label: texts.testStylesForPatientCorrecting,
      tone: StatusTone.info,
      icon: Icons.edit_rounded,
    ),
    TestResultState.reviewed => StatusStyle(
      label: texts.testStylesForPatientReviewed,
      tone: StatusTone.success,
      icon: Icons.task_alt_rounded,
    ),
  };
}
