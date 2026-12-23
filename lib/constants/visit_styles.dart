import 'package:flutter/material.dart';

import '../enums/care/medical_history_status.dart';
import '../enums/ui/status_tone.dart';
import '../models/ui/status_style.dart';

/// How the visit screens' own statuses read and look.
class VisitStyles {
  const VisitStyles._();

  static const history = <MedicalHistoryStatus, StatusStyle>{
    MedicalHistoryStatus.active: StatusStyle(
      label: 'Active',
      tone: StatusTone.warning,
      icon: Icons.monitor_heart_rounded,
    ),
    MedicalHistoryStatus.resolved: StatusStyle(
      label: 'Resolved',
      tone: StatusTone.success,
      icon: Icons.check_circle_rounded,
    ),
    MedicalHistoryStatus.unknown: StatusStyle(label: 'Not known', tone: StatusTone.neutral, icon: Icons.help_rounded),
  };
}
