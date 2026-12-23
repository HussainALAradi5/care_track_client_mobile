import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../config/routes/app_router.dart';
import '../../constants/notification_rules.dart';
import '../../constants/texts/notification_texts.dart';
import '../../controllers/notifications/notification_opener.dart';
import '../../controllers/ui/app_toast_controller.dart';
import '../../models/ui/app_toast.dart';
import '../../utilities/ui/close_overlays.dart';

/// Floats toasts over whatever is on screen; a live notification's toast has an action that opens it.
class AppToastHost extends ConsumerWidget {
  const AppToastHost({super.key, required this.child});

  final Widget child;

  /// Closes what is over the pages first: a form left there would cover the page that opens.
  Future<void> _open(WidgetRef ref, AppToast toast) async {
    final router = ref.read(appRouterProvider);
    final opener = ref.read(notificationOpenerProvider);
    final toasts = ref.read(appToastProvider.notifier);
    final root = router.routerDelegate.navigatorKey.currentState;
    if (root != null && !await closeOverlays(root)) {
      toasts.show(const AppToast(message: NotificationTexts.stillSending));
      return;
    }
    final path = await opener.open(toast.notification!);
    if (path != null) router.go(path);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(appToastProvider, (_, toast) {
      if (toast == null) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            duration: NotificationRules.toastSeconds,
            // With an action it would otherwise stay, over the button of an open form.
            persist: false,
            showCloseIcon: true,
            content: Text(toast.message),
            action: toast.notification == null || toast.actionLabel == null
                ? null
                : SnackBarAction(label: toast.actionLabel!, onPressed: () => _open(ref, toast)),
          ),
        );
    });
    return child;
  }
}
