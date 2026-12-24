import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_spacing.dart';
import '../../constants/guardian_styles.dart';
import '../../constants/texts/family_texts.dart';
import '../../controllers/auth/auth_controller.dart';
import '../../enums/identity/care_state.dart';
import '../../models/ui/confirm_config.dart';
import '../../utilities/time/dates.dart';
import '../common/buttons/app_button.dart';
import '../common/display/section_card.dart';
import '../common/feedback/confirm_sheet.dart';
import '../common/feedback/empty_state.dart';
import '../common/inputs/birth_date_field.dart';

/// Instead of the patient screens: asks for a missing birth date once, or explains that a guardian looks after the
/// care.
class CareCheck extends ConsumerStatefulWidget {
  const CareCheck({super.key});

  @override
  ConsumerState<CareCheck> createState() => _CareCheckState();
}

class _CareCheckState extends ConsumerState<CareCheck> {
  DateTime? _birthDate;

  /// Asked twice, because a mistake can only be put right by the hospital.
  Future<void> _save(DateTime day) async {
    final config = ConfirmConfig(
      title: FamilyTexts.birthConfirmTitle,
      message: FamilyTexts.birthConfirmMessage(calendarDay(day)),
      confirmLabel: FamilyTexts.birthConfirm,
      keepLabel: FamilyTexts.birthChange,
    );
    if (await showConfirmSheet(context, config)) await ref.read(authControllerProvider.notifier).saveBirthDate(day);
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authControllerProvider).value;
    final day = _birthDate;
    return ListView(
      padding: AppSpacing.page,
      children: [
        if (user?.careState == CareState.underAge)
          EmptyState(
            icon: GuardianStyles.family,
            title: FamilyTexts.underAgeTitle,
            hint: FamilyTexts.underAgeLead(user!.adultAge),
          )
        else
          SectionCard(
            title: FamilyTexts.birthTitle,
            icon: Icons.cake_rounded,
            hint: FamilyTexts.birthLead,
            children: [
              BirthDateField(
                label: FamilyTexts.birthDate,
                value: day,
                placeholder: FamilyTexts.birthChoose,
                onChanged: (picked) => setState(() => _birthDate = picked),
              ),
              const SizedBox(height: AppSpacing.large),
              AppButton(
                label: FamilyTexts.birthSave,
                icon: Icons.check_rounded,
                expand: true,
                onPressed: day == null ? null : () => _save(day),
              ),
            ],
          ),
      ],
    );
  }
}
