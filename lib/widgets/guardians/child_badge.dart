import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/guardian_styles.dart';
import '../../constants/texts/guardian_texts.dart';
import '../../controllers/auth/auth_controller.dart';
import '../../enums/ui/status_tone.dart';
import '../../models/ui/status_style.dart';
import '../../utilities/guardians/age.dart';
import '../common/status/status_chip.dart';

/// "Child, 7 years" beside a patient's name; nothing for an adult or an unknown birth date.
class ChildBadge extends ConsumerWidget {
  const ChildBadge({super.key, required this.birthDate});

  final DateTime? birthDate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final adultAge = ref.watch(authControllerProvider.select((auth) => auth.value?.adultAge));
    final born = birthDate;
    final today = DateTime.now();
    if (born == null || adultAge == null || ageOn(born, today) >= adultAge) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: StatusChip(
        status: StatusStyle(
          label: GuardianTexts.child(ageText(born, today)),
          tone: StatusTone.info,
          icon: GuardianStyles.child,
        ),
      ),
    );
  }
}
