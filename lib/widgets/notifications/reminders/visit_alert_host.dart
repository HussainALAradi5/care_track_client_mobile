import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../config/routes/app_router.dart';
import '../../../constants/texts/notification_texts.dart';
import '../../../controllers/notifications/notification_opener.dart';
import '../../../controllers/notifications/opened_alert_controller.dart';
import '../../../controllers/notifications/visit_reminders_controller.dart';
import '../../../controllers/ui/app_toast_controller.dart';
import '../../../models/notifications/visit_alert_target.dart';
import '../../../models/ui/app_toast.dart';
import '../../../utilities/ui/close_overlays.dart';

/// Keeps the phone's reminders up to date while the app runs, and opens the visits when one was tapped.
class VisitAlertHost extends ConsumerWidget {
  const VisitAlertHost({super.key, required this.child});

  final Widget child;

  Future<void> _open(WidgetRef ref, VisitAlertTarget target) async {
    final router = ref.read(appRouterProvider);
    final opener = ref.read(notificationOpenerProvider);
    final toasts = ref.read(appToastProvider.notifier);
    ref.read(openedAlertProvider.notifier).done();
    // This may run while the app is drawing, when nothing on the screen may be looked at or closed yet.
    await WidgetsBinding.instance.endOfFrame;
    final root = router.routerDelegate.navigatorKey.currentState;
    if (root != null && !await closeOverlays(root)) {
      toasts.show(AppToast(message: NotificationTexts.stillSending));
      return;
    }
    router.go(await opener.openVisits(hospitalId: target.hospitalId, childId: target.childId));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(visitRemindersProvider);
    ref.listen(alertToOpenProvider, (_, target) {
      if (target != null) _open(ref, target);
    });
    return child;
  }
}
