import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/identity_rules.dart';
import '../../../constants/texts/identity_texts.dart';
import '../../../controllers/auth/auth_controller.dart';
import '../../../controllers/core/service_providers.dart';
import '../../../controllers/identity/sign_up_form_controller.dart';
import '../../../dtos/identity/link_code_request.dart';
import '../../../enums/ui/button_variant.dart';
import '../../../models/common/user_facing_error.dart';
import '../../common/buttons/app_button.dart';
import '../../common/display/section_card.dart';
import '../../common/feedback/app_snack.dart';
import '../../common/inputs/birth_date_field.dart';

/// Asked first: a code from Reception opens the record the hospital already has, instead of a second one.
class HospitalCodeSection extends ConsumerStatefulWidget {
  const HospitalCodeSection({super.key});

  @override
  ConsumerState<HospitalCodeSection> createState() => _HospitalCodeSectionState();
}

class _HospitalCodeSectionState extends ConsumerState<HospitalCodeSection> {
  var _code = '';
  DateTime? _birthDate;

  Future<void> _open() async {
    final birthDate = _birthDate;
    if (_code.trim().isEmpty || birthDate == null) throw UserFacingError(IdentityTexts.wantsBoth);
    final user = await ref.read(signUpServiceProvider).linkCode(LinkCodeRequest(code: _code, birthDate: birthDate));
    if (!mounted) return;
    AppSnack.success(context, IdentityTexts.opened);
    ref.read(authControllerProvider.notifier).completeSignUp(user);
  }

  @override
  Widget build(BuildContext context) {
    final hasCode = ref.watch(signUpFormProvider.select((draft) => draft.hasCode));
    final form = ref.read(signUpFormProvider.notifier);
    return SectionCard(
      title: IdentityTexts.askQuestion,
      icon: Icons.key_rounded,
      hint: IdentityTexts.askHint,
      children: [
        if (hasCode) ...[
          TextField(
            textDirection: TextDirection.ltr,
            textAlign: Directionality.of(context) == TextDirection.rtl ? TextAlign.right : TextAlign.left,
            textCapitalization: TextCapitalization.characters,
            autocorrect: false,
            enableSuggestions: false,
            maxLength: IdentityRules.codeMax,
            decoration: InputDecoration(
              labelText: IdentityTexts.code,
              helperText: IdentityTexts.codeHint,
              counterText: '',
            ),
            onChanged: (value) => _code = value,
          ),
          const SizedBox(height: AppSpacing.medium),
          BirthDateField(
            label: IdentityTexts.birthDate,
            value: _birthDate,
            onChanged: (value) => setState(() => _birthDate = value),
          ),
          const SizedBox(height: AppSpacing.medium),
          AppButton(label: IdentityTexts.open, icon: Icons.lock_open_rounded, expand: true, onPressed: _open),
          const SizedBox(height: AppSpacing.small),
        ],
        AppButton(
          label: hasCode ? IdentityTexts.noCode : IdentityTexts.haveCode,
          variant: hasCode ? ButtonVariant.text : ButtonVariant.outlined,
          expand: true,
          onPressed: () async => form.setHasCode(!hasCode),
        ),
      ],
    );
  }
}
