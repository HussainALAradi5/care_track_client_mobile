import 'package:flutter/material.dart';

import '../../constants/direction_icons.dart';
import '../../constants/app_spacing.dart';
import '../../constants/guardian_styles.dart';
import '../../constants/texts/family_texts.dart';
import '../../enums/ui/button_variant.dart';
import '../../models/guardians/my_child.dart';
import '../../utilities/guardians/age.dart';
import '../../utilities/time/dates.dart';
import '../common/buttons/app_button.dart';
import '../common/display/avatar.dart';
import '../common/status/status_chip.dart';

/// A child of the signed-in person at one hospital: what to do next, or how to open their care.
class ChildCard extends StatelessWidget {
  const ChildCard({
    super.key,
    required this.child,
    required this.isOpen,
    required this.onOpen,
    required this.onAddHospital,
    required this.onStop,
  });

  final MyChild child;

  /// The screens are for this child now.
  final bool isOpen;
  final Future<void> Function() onOpen;
  final Future<void> Function() onAddHospital;
  final Future<void> Function() onStop;

  String get _next {
    if (child.isWaiting) return FamilyTexts.waiting(child.hospitalName);
    return child.isConfirmed
        ? FamilyTexts.until(calendarDay(child.endsOn))
        : FamilyTexts.askHospital(child.hospitalName);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final age = ageText(child.birthDate, DateTime.now());
    return Card(
      child: Padding(
        padding: AppSpacing.card,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Avatar(name: child.childName),
                const SizedBox(width: AppSpacing.medium),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(child.childName, style: theme.textTheme.titleMedium),
                      Text(
                        '$age · ${child.hospitalName} · ${GuardianStyles.relationshipLabels[child.relationship]}',
                        style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.medium),
            StatusChip(status: GuardianStyles.status[child.status]!),
            const SizedBox(height: AppSpacing.small),
            Text(_next),
            if (child.isWaiting || child.isConfirmed) ...[
              const SizedBox(height: AppSpacing.medium),
              Wrap(
                spacing: AppSpacing.small,
                runSpacing: AppSpacing.small,
                children: [
                  if (child.isConfirmed) ...[
                    AppButton(
                      label: isOpen ? FamilyTexts.openNow : FamilyTexts.open,
                      icon: DirectionIcons.signIn,
                      onPressed: isOpen ? null : onOpen,
                    ),
                    AppButton(
                      label: FamilyTexts.addHospital,
                      icon: Icons.add_home_work_rounded,
                      variant: ButtonVariant.outlined,
                      onPressed: onAddHospital,
                    ),
                  ],
                  AppButton(
                    label: child.isWaiting ? FamilyTexts.withdraw : FamilyTexts.stop,
                    icon: Icons.close_rounded,
                    variant: ButtonVariant.text,
                    onPressed: onStop,
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
