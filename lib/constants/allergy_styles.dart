import 'package:flutter/material.dart';

import '../enums/care/allergy_kind.dart';
import '../enums/care/allergy_state.dart';
import '../enums/care/medicine_allergy_result.dart';
import '../enums/ui/status_tone.dart';
import '../models/care/allergy_overview.dart';
import '../models/care/medicine_allergy.dart';
import '../models/ui/status_style.dart';
import 'texts/allergy_texts.dart';

/// How allergies and a medicine's result read and look. No known allergies and no match stay neutral, never "safe".
class AllergyStyles {
  const AllergyStyles._();

  static StatusStyle get loadFailed =>
      StatusStyle(label: AllergyTexts.loadFailed, tone: StatusTone.danger, icon: Icons.cloud_off_rounded);
  static StatusStyle get checkFailed =>
      StatusStyle(label: AllergyTexts.checkFailed, tone: StatusTone.danger, icon: Icons.cloud_off_rounded);
  static StatusStyle get closed =>
      StatusStyle(label: AllergyTexts.closed, tone: StatusTone.neutral, icon: Icons.block_rounded);

  static StatusStyle overview(AllergyOverview overview) => switch (overview.state) {
    AllergyState.recorded => StatusStyle(
      label: AllergyTexts.recorded(overview.active),
      tone: StatusTone.danger,
      icon: Icons.warning_rounded,
    ),
    AllergyState.noneKnown => StatusStyle(
      label: AllergyTexts.noneKnown,
      tone: StatusTone.neutral,
      icon: Icons.info_outline_rounded,
    ),
    AllergyState.notAsked => StatusStyle(
      label: AllergyTexts.notAsked,
      tone: StatusTone.warning,
      icon: Icons.help_rounded,
    ),
  };

  /// [overview] tells the two reasons for "Not checked" apart, and which written allergies were not compared.
  static StatusStyle medicine(MedicineAllergy found, AllergyOverview? overview) => switch (found.result) {
    MedicineAllergyResult.match => StatusStyle(
      label: AllergyTexts.match(found.allergies),
      tone: StatusTone.danger,
      icon: Icons.warning_rounded,
    ),
    MedicineAllergyResult.related => StatusStyle(
      label: AllergyTexts.related(found.allergies),
      tone: StatusTone.warning,
      icon: Icons.warning_amber_rounded,
    ),
    MedicineAllergyResult.notChecked => StatusStyle(
      label: overview?.state == AllergyState.notAsked ? AllergyTexts.notCheckedNotAsked : AllergyTexts.noIngredients,
      tone: StatusTone.warning,
      icon: Icons.help_rounded,
    ),
    MedicineAllergyResult.noMatch => StatusStyle(
      label: AllergyTexts.noMatch(overview?.active.where((a) => a.kind == AllergyKind.written) ?? const []),
      tone: StatusTone.neutral,
      icon: Icons.info_outline_rounded,
    ),
  };
}
