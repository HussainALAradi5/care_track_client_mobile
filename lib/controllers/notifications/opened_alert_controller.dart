import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/notifications/visit_alert_target.dart';
import '../auth/auth_controller.dart';

/// The alert the person tapped, until its visit is opened. It waits while they still have to sign in.
class OpenedAlertController extends Notifier<VisitAlertTarget?> {
  @override
  VisitAlertTarget? build() => null;

  void opened(VisitAlertTarget? target) => state = target;
  void done() => state = null;
}

final openedAlertProvider = NotifierProvider<OpenedAlertController, VisitAlertTarget?>(OpenedAlertController.new);

/// The tapped alert once the person it was for is signed in; never for somebody else on the same phone.
final alertToOpenProvider = Provider<VisitAlertTarget?>((ref) {
  final target = ref.watch(openedAlertProvider);
  return target != null && target.personId == ref.watch(signedInUserIdProvider) ? target : null;
});
