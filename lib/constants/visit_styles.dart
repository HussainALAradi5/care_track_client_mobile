import '../l10n/texts.dart';

import 'package:flutter/material.dart';

import '../enums/care/medical_history_status.dart';
import '../enums/ui/status_tone.dart';
import '../models/ui/status_style.dart';

/// How the visit screens' own statuses read and look.
class VisitStyles {
  const VisitStyles._();

  static Map<MedicalHistoryStatus, StatusStyle> get history => {
    MedicalHistoryStatus.active: StatusStyle(
      label: texts.visitStylesHistoryActive,
      tone: StatusTone.warning,
      icon: Icons.monitor_heart_rounded,
    ),
    MedicalHistoryStatus.resolved: StatusStyle(
      label: texts.visitStylesHistoryResolved,
      tone: StatusTone.success,
      icon: Icons.check_circle_rounded,
    ),
    MedicalHistoryStatus.unknown: StatusStyle(
      label: texts.visitStylesHistoryUnknown,
      tone: StatusTone.neutral,
      icon: Icons.help_rounded,
    ),
  };
}
