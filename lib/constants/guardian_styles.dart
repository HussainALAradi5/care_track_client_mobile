import 'package:flutter/material.dart';

import '../enums/guardians/guardian_relationship.dart';
import '../enums/guardians/guardianship_status.dart';
import '../enums/ui/status_tone.dart';
import '../models/ui/filter_option.dart';
import '../models/ui/status_style.dart';

/// How guardians and requests for a child read.
class GuardianStyles {
  const GuardianStyles._();

  static const child = Icons.child_care_rounded;
  static const family = Icons.family_restroom_rounded;

  static const relationshipLabels = {
    GuardianRelationship.father: 'Father',
    GuardianRelationship.mother: 'Mother',
    GuardianRelationship.legalGuardian: 'Legal guardian',
  };

  static const relationships = [
    FilterOption(value: GuardianRelationship.father, label: 'Father', icon: Icons.man_rounded),
    FilterOption(value: GuardianRelationship.mother, label: 'Mother', icon: Icons.woman_rounded),
    FilterOption(value: GuardianRelationship.legalGuardian, label: 'Legal guardian', icon: Icons.gavel_rounded),
  ];

  static const status = {
    GuardianshipStatus.waiting: StatusStyle(
      label: 'Waiting for the hospital',
      tone: StatusTone.warning,
      icon: Icons.hourglass_top_rounded,
    ),
    GuardianshipStatus.confirmed: StatusStyle(
      label: 'Confirmed',
      tone: StatusTone.success,
      icon: Icons.verified_user_rounded,
    ),
    GuardianshipStatus.refused: StatusStyle(label: 'Refused', tone: StatusTone.danger, icon: Icons.block_rounded),
    GuardianshipStatus.ended: StatusStyle(label: 'Ended', tone: StatusTone.neutral, icon: Icons.history_rounded),
  };
}
