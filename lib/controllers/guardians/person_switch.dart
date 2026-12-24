import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/texts/family_texts.dart';
import '../../models/guardians/child_in_care.dart';
import '../../models/ui/app_toast.dart';
import '../auth/auth_controller.dart';
import '../care/patient_context_controller.dart';
import '../identity/care_mode_controller.dart';
import '../ui/app_toast_controller.dart';
import 'acting_controller.dart';
import 'family_controller.dart';

/// Changes who the patient screens are for. True while it does: the router then shows only the splash screen, so
/// nothing of the previous person stays open.
class PersonSwitch extends Notifier<bool> {
  Future<void>? _checking;

  @override
  bool build() => false;

  /// Null is the person themself.
  Future<void> switchTo(ChildInCare? child) async {
    if (child?.id == ref.read(childInCareProvider)?.id) return;
    state = true;
    try {
      await SchedulerBinding.instance.endOfFrame;
      final isStaff = ref.read(authControllerProvider).value?.userType.isStaff ?? false;
      if (child != null && isStaff) await ref.read(careModeProvider.notifier).set(true);
      ref.read(actingChoiceProvider.notifier).choose(child);
      // A failed load shows on the screen that opens.
      await ref.read(patientContextProvider.future).then<void>((_) {}, onError: (_) {});
    } finally {
      state = false;
    }
  }

  /// The server refused to let the person act: goes back to them when the child is no longer theirs.
  Future<void> refused() => _checking ??= _check().whenComplete(() => _checking = null);

  Future<void> _check() async {
    final List<ChildInCare> people;
    try {
      people = ChildInCare.of(await ref.read(familyProvider.notifier).refresh());
    } catch (_) {
      return;
    }
    final child = ref.read(childInCareProvider);
    if (child == null || people.any((person) => person.id == child.id)) return;
    await switchTo(null);
    ref.read(appToastProvider.notifier).show(const AppToast(message: FamilyTexts.accessEnded));
  }
}

final personSwitchProvider = NotifierProvider<PersonSwitch, bool>(PersonSwitch.new);
