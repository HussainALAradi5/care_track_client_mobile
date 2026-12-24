import '../l10n/texts.dart';

import 'package:flutter/material.dart';

import '../enums/identity/gender.dart';
import '../enums/identity/user_type.dart';
import '../models/ui/filter_option.dart';
import 'texts/sign_up_texts.dart';

/// How account types read.
class IdentityStyles {
  const IdentityStyles._();

  static List<FilterOption<Gender>> get genders => [
    FilterOption(value: Gender.female, label: SignUpTexts.female, icon: Icons.female_rounded),
    FilterOption(value: Gender.male, label: SignUpTexts.male, icon: Icons.male_rounded),
  ];

  static Map<UserType, String> get userTypeLabels => {
    UserType.patient: texts.identityStylesUserTypeLabelsPatient,
    UserType.doctor: texts.identityStylesUserTypeLabelsDoctor,
    UserType.nurse: texts.identityStylesUserTypeLabelsNurse,
    UserType.pharmacist: texts.identityStylesUserTypeLabelsPharmacist,
    UserType.administrator: texts.identityStylesUserTypeLabelsAdministrator,
    UserType.employee: texts.identityStylesUserTypeLabelsEmployee,
    UserType.accountant: texts.identityStylesUserTypeLabelsAccountant,
  };
}
