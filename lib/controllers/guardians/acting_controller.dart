import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/guardians/child_in_care.dart';
import '../auth/auth_controller.dart';
import '../identity/care_mode_controller.dart';

/// The child somebody chose to look after, until they switch back, sign out or close the app. Change it with
/// personSwitchProvider, which also closes the open screens.
class ActingController extends Notifier<ChildInCare?> {
  @override
  ChildInCare? build() {
    ref.watch(signedInUserIdProvider);
    return null;
  }

  void choose(ChildInCare? child) => state = child;
}

final actingChoiceProvider = NotifierProvider<ActingController, ChildInCare?>(ActingController.new);

/// The child the patient screens are for; null for the person themself, and always at work.
final childInCareProvider = Provider<ChildInCare?>((ref) {
  final isStaff = ref.watch(authControllerProvider.select((auth) => auth.value?.userType.isStaff ?? false));
  return isStaff && !ref.watch(careModeProvider) ? null : ref.watch(actingChoiceProvider);
});

/// Whose care the patient screens show: the child, else the signed-in person. What one patient's data hangs on, so
/// none of it stays when the person switches or signs out.
final carePatientIdProvider = Provider<String?>(
  (ref) => ref.watch(childInCareProvider.select((child) => child?.id)) ?? ref.watch(signedInUserIdProvider),
);
