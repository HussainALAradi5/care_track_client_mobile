import '../l10n/texts.dart';

import 'package:flutter/material.dart';

import '../enums/pharmacy/prescription_status.dart';
import '../enums/ui/status_tone.dart';
import '../models/ui/status_style.dart';

/// How a prescription's status reads and looks, for the doctor and the patient alike.
class PrescriptionStyles {
  const PrescriptionStyles._();

  static Map<PrescriptionStatus, StatusStyle> get status => {
    PrescriptionStatus.issued: StatusStyle(
      label: texts.prescriptionStylesStatusIssued,
      tone: StatusTone.info,
      icon: Icons.hourglass_top_rounded,
    ),
    PrescriptionStatus.partiallyCollected: StatusStyle(
      label: texts.prescriptionStylesStatusPartiallyCollected,
      tone: StatusTone.warning,
      icon: Icons.timelapse_rounded,
    ),
    PrescriptionStatus.collected: StatusStyle(
      label: texts.prescriptionStylesStatusCollected,
      tone: StatusTone.success,
      icon: Icons.check_circle_rounded,
    ),
    PrescriptionStatus.cancelled: StatusStyle(
      label: texts.prescriptionStylesStatusCancelled,
      tone: StatusTone.neutral,
      icon: Icons.block_rounded,
    ),
  };
}
