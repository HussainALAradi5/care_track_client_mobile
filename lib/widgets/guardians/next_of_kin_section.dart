import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/texts/family_texts.dart';
import '../../controllers/guardians/acting_controller.dart';
import '../../controllers/guardians/next_of_kin_controller.dart';
import '../common/display/section_card.dart';
import '../common/feedback/async_body.dart';
import 'next_of_kin_form.dart';

/// Whom the hospital calls about the person the screens are for.
class NextOfKinSection extends ConsumerWidget {
  const NextOfKinSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final child = ref.watch(childInCareProvider);
    return SectionCard(
      title: FamilyTexts.kinTitle,
      icon: Icons.contact_phone_rounded,
      hint: child == null ? FamilyTexts.kinLeadMe : FamilyTexts.kinLeadChild(child.name),
      children: [
        AsyncBody(
          value: ref.watch(nextOfKinProvider),
          skeletonRows: 1,
          onRetry: () => ref.invalidate(nextOfKinProvider),
          // Another version is another form, so what was saved replaces what was typed.
          data: (kin) => NextOfKinForm(key: ValueKey(kin.version), stored: kin),
        ),
      ],
    );
  }
}
