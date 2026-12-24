import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_spacing.dart';
import '../../constants/texts/family_texts.dart';
import '../../controllers/guardians/acting_controller.dart';
import '../../controllers/guardians/family_controller.dart';
import 'person_sheet.dart';

/// Opens the choice of who the patient screens are for. Shown once the person has a child to act for.
class PersonChip extends ConsumerWidget {
  const PersonChip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(peopleInCareProvider).isEmpty) return const SizedBox.shrink();
    final child = ref.watch(childInCareProvider);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.large),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: ActionChip(
          avatar: const Icon(Icons.expand_more_rounded),
          label: Text(FamilyTexts.forPerson(child?.name ?? FamilyTexts.me), overflow: TextOverflow.ellipsis),
          onPressed: () => showPersonSheet(context),
        ),
      ),
    );
  }
}
