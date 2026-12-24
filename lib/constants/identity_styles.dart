import 'package:flutter/material.dart';

import '../enums/identity/gender.dart';
import '../enums/identity/user_type.dart';
import '../models/ui/filter_option.dart';
import 'texts/sign_up_texts.dart';

/// How account types read.
class IdentityStyles {
  const IdentityStyles._();

  static const genders = [
    FilterOption(value: Gender.female, label: SignUpTexts.female, icon: Icons.female_rounded),
    FilterOption(value: Gender.male, label: SignUpTexts.male, icon: Icons.male_rounded),
  ];

  static const userTypeLabels = {
    UserType.patient: 'Patient',
    UserType.doctor: 'Doctor',
    UserType.nurse: 'Nurse',
    UserType.pharmacist: 'Pharmacist',
    UserType.administrator: 'Administrator',
    UserType.employee: 'Employee',
    UserType.accountant: 'Accountant',
  };
}
