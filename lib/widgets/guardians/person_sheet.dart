import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../constants/app_spacing.dart';
import '../../constants/guardian_styles.dart';
import '../../constants/route_paths.dart';
import '../../constants/texts/family_texts.dart';
import '../../controllers/guardians/acting_controller.dart';
import '../../controllers/guardians/family_controller.dart';
import '../../controllers/guardians/person_switch.dart';
import '../../models/guardians/child_in_care.dart';
import '../../utilities/guardians/age.dart';

Future<void> showPersonSheet(BuildContext context) =>
    showModalBottomSheet<void>(context: context, isScrollControlled: true, builder: (_) => const PersonSheet());

/// Me and every child the person may act for, and the way to My family.
class PersonSheet extends ConsumerWidget {
  const PersonSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(childInCareProvider)?.id;
    Future<void> choose(ChildInCare? child) async {
      final people = ref.read(personSwitchProvider.notifier);
      Navigator.pop(context);
      await people.switchTo(child);
    }

    Widget? tick(bool chosen) => chosen ? const Icon(Icons.check_rounded) : null;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: AppSpacing.large),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.large, vertical: AppSpacing.small),
              child: Text(FamilyTexts.whoTitle, style: Theme.of(context).textTheme.titleLarge),
            ),
            ListTile(
              leading: const Icon(Icons.person_rounded),
              title: const Text(FamilyTexts.me),
              selected: current == null,
              trailing: tick(current == null),
              onTap: () => choose(null),
            ),
            for (final child in ref.watch(peopleInCareProvider))
              ListTile(
                leading: const Icon(GuardianStyles.child),
                title: Text(child.name),
                subtitle: Text(ageText(child.birthDate, DateTime.now())),
                selected: child.id == current,
                trailing: tick(child.id == current),
                onTap: () => choose(child),
              ),
            const Divider(),
            ListTile(
              leading: const Icon(GuardianStyles.family),
              title: const Text(FamilyTexts.title),
              onTap: () {
                final router = GoRouter.of(context);
                Navigator.pop(context);
                router.push(RoutePaths.family);
              },
            ),
          ],
        ),
      ),
    );
  }
}
