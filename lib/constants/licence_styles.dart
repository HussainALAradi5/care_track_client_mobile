import '../l10n/texts.dart';

import 'package:flutter/material.dart';

import '../enums/ui/status_tone.dart';
import '../enums/workforce/licence_state.dart';
import '../models/ui/status_style.dart';

/// How a professional licence reads and looks.
Map<LicenceState, StatusStyle> get licenceStyles => {
  LicenceState.missing: StatusStyle(
    label: texts.licenceStylesLicenceStylesMissing,
    tone: StatusTone.danger,
    icon: Icons.help_outline_rounded,
  ),
  LicenceState.expired: StatusStyle(
    label: texts.licenceStylesLicenceStylesExpired,
    tone: StatusTone.danger,
    icon: Icons.event_busy_rounded,
  ),
  LicenceState.expiresSoon: StatusStyle(
    label: texts.licenceStylesLicenceStylesExpiresSoon,
    tone: StatusTone.warning,
    icon: Icons.schedule_rounded,
  ),
  LicenceState.valid: StatusStyle(
    label: texts.licenceStylesLicenceStylesValid,
    tone: StatusTone.success,
    icon: Icons.verified_outlined,
  ),
};
