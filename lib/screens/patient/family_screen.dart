import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_spacing.dart';
import '../../constants/guardian_styles.dart';
import '../../constants/texts/family_texts.dart';
import '../../controllers/care/patient_context_controller.dart';
import '../../controllers/guardians/acting_controller.dart';
import '../../controllers/guardians/family_controller.dart';
import '../../controllers/guardians/next_of_kin_controller.dart';
import '../../controllers/guardians/person_switch.dart';
import '../../models/guardians/child_in_care.dart';
import '../../models/guardians/my_child.dart';
import '../../models/ui/confirm_config.dart';
import '../../widgets/common/buttons/app_button.dart';
import '../../widgets/common/feedback/app_snack.dart';
import '../../widgets/common/feedback/async_body.dart';
import '../../widgets/common/feedback/confirm_sheet.dart';
import '../../widgets/common/feedback/empty_state.dart';
import '../../widgets/common/feedback/form_sheet.dart';
import '../../widgets/guardians/acting_bar.dart';
import '../../widgets/guardians/add_child_sheet.dart';
import '../../widgets/guardians/child_card.dart';
import '../../widgets/guardians/next_of_kin_section.dart';

/// The person's children and next of kin. Adding a child asks a hospital, which checks the papers.
class FamilyScreen extends ConsumerStatefulWidget {
  const FamilyScreen({super.key});

  @override
  ConsumerState<FamilyScreen> createState() => _FamilyScreenState();
}

class _FamilyScreenState extends ConsumerState<FamilyScreen> {
  @override
  void initState() {
    super.initState();
    // The hospital may have answered since the list was read.
    Future.microtask(() {
      if (mounted) ref.invalidate(familyProvider);
    });
  }

  Future<void> _add([MyChild? known]) => showFormSheet(
    context,
    AddChildSheet(
      known: known,
      onSent: (hospital) {
        if (mounted) AppSnack.success(context, FamilyTexts.sent(hospital));
      },
    ),
  );

  Future<void> _open(MyChild child) async {
    final person = ref.read(peopleInCareProvider).where((p) => p.id == child.childId).firstOrNull;
    if (person == null) return;
    // Taken first: switching closes this screen.
    final hospitals = ref.read(patientContextProvider.notifier);
    await ref.read(personSwitchProvider.notifier).switchTo(person);
    await hospitals.select(child.hospitalId);
  }

  Future<void> _stop(MyChild child) async {
    final config = ConfirmConfig(
      title: child.isWaiting ? FamilyTexts.withdrawTitle : FamilyTexts.stopTitle,
      message: child.isWaiting
          ? FamilyTexts.withdrawMessage(child.childName)
          : FamilyTexts.stopMessage(child.childName, child.hospitalName),
      confirmLabel: child.isWaiting ? FamilyTexts.withdraw : FamilyTexts.stop,
      danger: true,
    );
    if (!await showConfirmSheet(context, config)) return;
    final wasOpen = ref.read(childInCareProvider)?.id == child.childId && child.childId != null;
    await ref.read(familyProvider.notifier).stop(child);
    if (!mounted) return;
    AppSnack.success(context, FamilyTexts.stopped);
    if (!wasOpen) return;
    // The child may still be in their care at another hospital.
    final people = ChildInCare.of(await ref.read(familyProvider.future));
    if (!mounted) return;
    if (people.any((person) => person.id == child.childId)) {
      ref.invalidate(patientContextProvider);
    } else {
      await ref.read(personSwitchProvider.notifier).switchTo(null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final current = ref.watch(childInCareProvider)?.id;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text(FamilyTexts.title)),
      body: Column(
        children: [
          const ActingBar(),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                ref.invalidate(nextOfKinProvider);
                await ref.read(familyProvider.notifier).refresh();
              },
              child: ListView(
                padding: AppSpacing.page,
                children: [
                  Text(FamilyTexts.subtitle, style: theme.textTheme.bodyMedium),
                  const SizedBox(height: AppSpacing.large),
                  Text(FamilyTexts.childrenTitle, style: theme.textTheme.titleMedium),
                  const SizedBox(height: AppSpacing.small),
                  AsyncBody<List<MyChild>>(
                    value: ref.watch(familyProvider),
                    skeletonRows: 2,
                    onRetry: () => ref.invalidate(familyProvider),
                    data: (children) => Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (children.isEmpty)
                          const EmptyState(
                            icon: GuardianStyles.family,
                            title: FamilyTexts.emptyTitle,
                            hint: FamilyTexts.emptyHint,
                          ),
                        for (final child in children)
                          Padding(
                            key: ValueKey(child.id),
                            padding: const EdgeInsets.only(bottom: AppSpacing.medium),
                            child: ChildCard(
                              child: child,
                              isOpen: child.childId != null && child.childId == current,
                              onOpen: () => _open(child),
                              // Not awaited: the button would stay busy until the sheet closes.
                              onAddHospital: () async {
                                _add(child);
                              },
                              onStop: () => _stop(child),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.medium),
                  AppButton(
                    label: FamilyTexts.add,
                    icon: Icons.add_rounded,
                    expand: true,
                    onPressed: () async {
                      _add();
                    },
                  ),
                  const SizedBox(height: AppSpacing.xLarge),
                  const NextOfKinSection(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
