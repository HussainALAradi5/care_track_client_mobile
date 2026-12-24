import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../controllers/guardians/person_switch.dart';
import '../../controllers/auth/auth_controller.dart';
import '../../controllers/auth/pending_sign_up_controller.dart';
import '../../controllers/identity/care_mode_controller.dart';
import '../../controllers/privacy/due_notices_controller.dart';

/// Tells GoRouter to re-run its redirect whenever the sign-in state changes, or a privacy notice waits.
class RouterRefresh extends ChangeNotifier {
  RouterRefresh(Ref ref) {
    ref.listen(authControllerProvider, (_, _) => notifyListeners());
    ref.listen(pendingSignUpProvider, (_, _) => notifyListeners());
    ref.listen(personSwitchProvider, (_, _) => notifyListeners());
    ref.listen(careModeProvider, (_, _) => notifyListeners());
    ref.listen(dueNoticesProvider, (_, _) => notifyListeners());
  }
}
