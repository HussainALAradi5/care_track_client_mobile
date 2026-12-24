import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_spacing.dart';
import '../../constants/guardian_styles.dart';
import '../../constants/texts/family_texts.dart';
import '../../controllers/guardians/acting_controller.dart';
import '../../controllers/guardians/person_switch.dart';
import '../../utilities/guardians/age.dart';

/// Stays on top while the screens are for a child, so nobody mistakes whose they are; otherwise nothing.
class ActingBar extends ConsumerWidget {
  const ActingBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final child = ref.watch(childInCareProvider);
    if (child == null) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.secondaryContainer,
      child: Padding(
        padding: const EdgeInsetsDirectional.only(start: AppSpacing.large, end: AppSpacing.small),
        child: Row(
          children: [
            Icon(GuardianStyles.child, color: scheme.onSecondaryContainer),
            const SizedBox(width: AppSpacing.small),
            Expanded(
              child: Semantics(
                liveRegion: true,
                child: Text(
                  FamilyTexts.actingFor(child.name, ageText(child.birthDate, DateTime.now())),
                  style: TextStyle(color: scheme.onSecondaryContainer, fontWeight: FontWeight.w600),
                ),
              ),
            ),
            TextButton(
              onPressed: () => ref.read(personSwitchProvider.notifier).switchTo(null),
              child: const Text(FamilyTexts.backToMe),
            ),
          ],
        ),
      ),
    );
  }
}
