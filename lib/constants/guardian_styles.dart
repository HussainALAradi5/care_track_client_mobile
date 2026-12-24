import '../l10n/texts.dart';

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

  static Map<GuardianRelationship, String> get relationshipLabels => {
    GuardianRelationship.father: texts.guardianStylesRelationshipLabelsFather,
    GuardianRelationship.mother: texts.guardianStylesRelationshipLabelsMother,
    GuardianRelationship.legalGuardian: texts.guardianStylesRelationshipLabelsLegalGuardian,
  };

  static List<FilterOption<GuardianRelationship>> get relationships => [
    FilterOption(value: GuardianRelationship.father, label: texts.guardianStylesFilterOption, icon: Icons.man_rounded),
    FilterOption(
      value: GuardianRelationship.mother,
      label: texts.guardianStylesFilterOption2,
      icon: Icons.woman_rounded,
    ),
    FilterOption(
      value: GuardianRelationship.legalGuardian,
      label: texts.guardianStylesFilterOption3,
      icon: Icons.gavel_rounded,
    ),
  ];

  static Map<GuardianshipStatus, StatusStyle> get status => {
    GuardianshipStatus.waiting: StatusStyle(
      label: texts.guardianStylesStatusWaiting,
      tone: StatusTone.warning,
      icon: Icons.hourglass_top_rounded,
    ),
    GuardianshipStatus.confirmed: StatusStyle(
      label: texts.guardianStylesStatusConfirmed,
      tone: StatusTone.success,
      icon: Icons.verified_user_rounded,
    ),
    GuardianshipStatus.refused: StatusStyle(
      label: texts.guardianStylesStatusRefused,
      tone: StatusTone.danger,
      icon: Icons.block_rounded,
    ),
    GuardianshipStatus.ended: StatusStyle(
      label: texts.guardianStylesStatusEnded,
      tone: StatusTone.neutral,
      icon: Icons.history_rounded,
    ),
  };
}
