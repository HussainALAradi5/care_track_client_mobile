import '../l10n/texts.dart';

import 'package:flutter/material.dart';

import '../enums/facilities/hospital_type.dart';
import '../enums/facilities/opening_state.dart';
import '../enums/ui/status_tone.dart';
import '../models/ui/filter_option.dart';
import '../models/ui/status_style.dart';
import 'texts/care_mode_texts.dart';
import 'texts/hospital_texts.dart';

/// How opening states and hospital types read and look, on cards and filter chips.
class HospitalStyles {
  const HospitalStyles._();

  static Map<OpeningState, StatusStyle> get opening => {
    OpeningState.open24Hours: StatusStyle(
      label: texts.hospitalStylesOpeningOpen24Hours,
      tone: StatusTone.info,
      icon: Icons.all_inclusive_rounded,
    ),
    OpeningState.openNow: StatusStyle(
      label: texts.hospitalStylesOpeningOpenNow,
      tone: StatusTone.success,
      icon: Icons.door_front_door_rounded,
    ),
    OpeningState.closingSoon: StatusStyle(
      label: texts.hospitalStylesOpeningClosingSoon,
      tone: StatusTone.warning,
      icon: Icons.hourglass_bottom_rounded,
    ),
    OpeningState.closedNow: StatusStyle(
      label: texts.hospitalStylesOpeningClosedNow,
      tone: StatusTone.danger,
      icon: Icons.door_back_door_rounded,
    ),
  };

  static Map<HospitalType, StatusStyle> get type => {
    HospitalType.public: StatusStyle(
      label: texts.hospitalStylesTypePublic,
      tone: StatusTone.info,
      icon: Icons.account_balance_rounded,
    ),
    HospitalType.private: StatusStyle(
      label: texts.hospitalStylesTypePrivate,
      tone: StatusTone.neutral,
      icon: Icons.payments_rounded,
    ),
  };

  static StatusStyle get registered =>
      StatusStyle(label: CareModeTexts.registered, tone: StatusTone.success, icon: Icons.how_to_reg_rounded);

  static List<FilterOption<OpeningState>> get openingFilters => [
    FilterOption(value: null, label: HospitalTexts.all),
    for (final state in OpeningState.values) FilterOption(value: state, label: opening[state]!.label),
  ];

  static List<FilterOption<HospitalType>> get typeFilters => [
    FilterOption(value: null, label: HospitalTexts.publicAndPrivate),
    for (final kind in HospitalType.values) FilterOption(value: kind, label: type[kind]!.label),
  ];
}
