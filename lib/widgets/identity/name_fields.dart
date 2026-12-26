import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../../constants/identity_rules.dart';
import '../../constants/texts/identity_texts.dart';
import '../../constants/texts/sign_up_texts.dart';
import '../../models/identity/person_names.dart';

/// First, middle, and family name. [tried] shows what is missing.
class NameFields extends StatelessWidget {
  const NameFields({super.key, required this.names, required this.onChanged, required this.tried});

  final PersonNames names;
  final ValueChanged<PersonNames> onChanged;
  final bool tried;

  Widget _field(String label, String value, String autofill, ValueChanged<String> onChanged, {bool needed = true}) =>
      TextFormField(
        initialValue: value,
        textCapitalization: TextCapitalization.words,
        autofillHints: [autofill],
        maxLength: IdentityRules.nameMax,
        decoration: InputDecoration(
          labelText: label,
          counterText: '',
          errorText: needed && tried && value.trim().isEmpty ? SignUpTexts.required : null,
        ),
        onChanged: onChanged,
      );

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _field(
        IdentityTexts.firstName,
        names.first,
        AutofillHints.givenName,
        (value) => onChanged(names.copyWith(first: value)),
      ),
      const SizedBox(height: AppSpacing.medium),
      _field(
        IdentityTexts.middleName,
        names.middle,
        AutofillHints.middleName,
        (value) => onChanged(names.copyWith(middle: value)),
        needed: false,
      ),
      const SizedBox(height: AppSpacing.medium),
      _field(
        IdentityTexts.familyName,
        names.family,
        AutofillHints.familyName,
        (value) => onChanged(names.copyWith(family: value)),
      ),
    ],
  );
}
