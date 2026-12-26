import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../common/inputs/birth_date_field.dart';
import '../../../constants/identity_styles.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/texts/identity_texts.dart';
import '../../../constants/texts/sign_up_texts.dart';
import '../../../controllers/identity/sign_up_form_controller.dart';
import '../../../enums/identity/gender.dart';
import '../../../enums/identity/marital_status.dart';
import '../../../models/ui/filter_option.dart';
import '../../../validations/identity/phone.dart';
import '../../common/display/section_card.dart';
import '../../common/inputs/filter_chips.dart';
import '../../../utilities/text/digits.dart';
import '../name_fields.dart';

/// Names, gender, marital status, birth date, and the optional mobile number.
class AboutYouSection extends ConsumerWidget {
  const AboutYouSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(signUpFormProvider);
    final form = ref.read(signUpFormProvider.notifier);
    return SectionCard(
      title: SignUpTexts.aboutTitle,
      icon: Icons.person_rounded,
      hint: IdentityTexts.nameHint,
      children: [
        NameFields(names: draft.names, onChanged: form.setNames, tried: draft.tried),
        const SizedBox(height: AppSpacing.medium),
        FilterChips<Gender>(
          label: SignUpTexts.gender,
          options: IdentityStyles.genders,
          selected: draft.gender,
          onSelected: form.setGender,
          errorText: draft.tried && draft.gender == null ? SignUpTexts.required : null,
        ),
        const SizedBox(height: AppSpacing.medium),
        FilterChips<MaritalStatus>(
          label: SignUpTexts.maritalStatus,
          options: [
            FilterOption(value: MaritalStatus.single, label: SignUpTexts.single, icon: Icons.person_rounded),
            FilterOption(value: MaritalStatus.married, label: SignUpTexts.married, icon: Icons.group_rounded),
          ],
          selected: draft.maritalStatus,
          onSelected: form.setMaritalStatus,
          errorText: draft.tried && draft.maritalStatus == null ? SignUpTexts.required : null,
        ),
        const SizedBox(height: AppSpacing.medium),
        BirthDateField(
          label: SignUpTexts.dateOfBirth,
          helperText: SignUpTexts.dateOfBirthHint,
          value: draft.dateOfBirth,
          onChanged: form.setDateOfBirth,
          errorText: draft.tried && draft.dateOfBirth == null ? SignUpTexts.required : null,
        ),
        const SizedBox(height: AppSpacing.medium),
        TextField(
          keyboardType: TextInputType.phone,
          textDirection: TextDirection.ltr,
          textAlign: Directionality.of(context) == TextDirection.rtl ? TextAlign.right : TextAlign.left,
          inputFormatters: const [LatinDigitsFormatter()],
          decoration: InputDecoration(
            labelText: SignUpTexts.phone,
            helperText: SignUpTexts.phoneHint,
            helperMaxLines: 2,
            prefixIcon: const Icon(Icons.smartphone_rounded),
            errorText: isValidOptionalPhone(draft.phone) ? null : SignUpTexts.phoneInvalid,
          ),
          onChanged: form.setPhone,
        ),
      ],
    );
  }
}
