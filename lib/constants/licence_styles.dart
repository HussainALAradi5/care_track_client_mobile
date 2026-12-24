import 'package:flutter/material.dart';

import '../enums/ui/status_tone.dart';
import '../enums/workforce/licence_state.dart';
import '../models/ui/status_style.dart';

/// How a professional licence reads and looks.
const licenceStyles = <LicenceState, StatusStyle>{
  LicenceState.missing: StatusStyle(label: 'Missing', tone: StatusTone.danger, icon: Icons.help_outline_rounded),
  LicenceState.expired: StatusStyle(label: 'Ended', tone: StatusTone.danger, icon: Icons.event_busy_rounded),
  LicenceState.expiresSoon: StatusStyle(label: 'Ends soon', tone: StatusTone.warning, icon: Icons.schedule_rounded),
  LicenceState.valid: StatusStyle(label: 'Valid', tone: StatusTone.success, icon: Icons.verified_outlined),
};
