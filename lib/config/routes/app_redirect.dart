import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../controllers/guardians/person_switch.dart';
import '../../controllers/guardians/acting_controller.dart';
import '../../constants/route_paths.dart';
import '../../controllers/auth/auth_controller.dart';
import '../../controllers/auth/pending_sign_up_controller.dart';
import '../../controllers/identity/care_mode_controller.dart';
import '../../controllers/privacy/due_notices_controller.dart';

/// Where someone at [at] belongs; null keeps them there. Signed-out people only see sign-in, or the Finish signing up
/// form when their sign-in has no account yet; signed-in people never see either. Patients get the patient tabs,
/// accountants the books screens, and every other account type the staff screens. Each screen checks its own permission.
String? appRedirect(Ref ref, String at) {
  final auth = ref.read(authControllerProvider);
  if (auth.isLoading && !auth.hasValue) return RoutePaths.splash;
  final user = auth.value;
  // The hospital search is public and opens over any side.
  if (at == RoutePaths.find) return null;
  if (user == null) {
    final allowed = ref.read(pendingSignUpProvider) ? RoutePaths.signUp : RoutePaths.signIn;
    return at == allowed ? null : allowed;
  }
  // While the person switches between their own care and a child's, nothing of the previous one stays open.
  if (ref.read(personSwitchProvider)) return at == RoutePaths.splash ? null : RoutePaths.splash;
  // The privacy notice comes before everything else until it is read.
  if (ref.read(dueNoticesProvider).value?.isNotEmpty ?? false) {
    return at == RoutePaths.privacyNotice ? null : RoutePaths.privacyNotice;
  }
  // The inbox and the person's own account open over any side of the app.
  if (at == RoutePaths.notifications ||
      at == RoutePaths.profile ||
      at == RoutePaths.privacy ||
      at == RoutePaths.family ||
      // Registering is for oneself; for a child it goes through My family.
      (at == RoutePaths.hospitals && ref.read(childInCareProvider) == null) ||
      at.startsWith(RoutePaths.chat)) {
    return null;
  }
  final onBooksRoute = at.startsWith(RoutePaths.books);
  final onStaffRoute = at.startsWith(RoutePaths.staff);
  // Patients, and staff on "My care", are on the patient side.
  if (!user.userType.isStaff || ref.read(careModeProvider)) {
    // A staff member on My care may still act on a sick note in My leave.
    if (user.userType.isStaff && at == RoutePaths.staffLeave) return null;
    final leaves =
        onStaffRoute ||
        onBooksRoute ||
        at == RoutePaths.signIn ||
        at == RoutePaths.signUp ||
        at == RoutePaths.splash ||
        at == RoutePaths.hospitals ||
        at == RoutePaths.privacyNotice;
    return leaves ? RoutePaths.home : null;
  }
  if (user.userType.isAccountant) return onBooksRoute ? null : RoutePaths.books;
  return onStaffRoute ? null : RoutePaths.staff;
}
