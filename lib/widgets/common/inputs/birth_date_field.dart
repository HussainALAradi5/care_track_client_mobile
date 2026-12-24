import 'package:flutter/material.dart';

import '../../../constants/identity_rules.dart';
import '../../../utilities/time/dates.dart';
import '../pickers/app_pickers.dart';
import 'picker_field.dart';

/// A day in the past, picked from the calendar; it opens [startYearsAgo] back.
class BirthDateField extends StatelessWidget {
  const BirthDateField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.placeholder = '',
    this.helperText,
    this.errorText,
    this.startYearsAgo = IdentityRules.defaultBirthYearsAgo,
  });

  final String label;
  final DateTime? value;
  final ValueChanged<DateTime> onChanged;
  final String placeholder;
  final String? helperText;
  final String? errorText;
  final int startYearsAgo;

  Future<void> _pick(BuildContext context) async {
    final today = startOfDay(DateTime.now());
    final picked = await AppPickers.date(
      context,
      initialDate: value ?? DateTime(today.year - startYearsAgo),
      firstDate: DateTime(IdentityRules.firstBirthYear),
      lastDate: today.subtract(const Duration(days: 1)),
    );
    if (picked != null) onChanged(picked);
  }

  @override
  Widget build(BuildContext context) => PickerField(
    label: label,
    helperText: helperText,
    errorText: errorText,
    value: value == null ? placeholder : longDate(value!),
    icon: Icons.cake_rounded,
    onTap: () => _pick(context),
  );
}
