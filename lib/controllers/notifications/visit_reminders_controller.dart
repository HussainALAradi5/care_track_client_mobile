import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/care/coming_reminder.dart';
import '../../models/identity/session_user.dart';
import '../../models/notifications/visit_alert_target.dart';
import '../../utilities/notifications/visit_alerts.dart';
import '../auth/auth_controller.dart';
import '../core/service_providers.dart';
import '../ui/app_foreground_controller.dart';
import '../ui/language_controller.dart';
import 'opened_alert_controller.dart';

/// Keeps the phone's alerts the same as the server's list: at the start, when the app comes back to the front, in a new
/// language, and after a change to a visit. Signed out there are none.
class VisitRemindersController extends Notifier<void> {
  String? _personId;
  var _request = 0;

  /// The phone does one thing after the other, so signing out in the middle still takes everything away.
  Future<void> _phoneWork = Future.value();

  @override
  void build() {
    final alerts = ref.read(phoneAlertsProvider);
    if (!alerts.isSupported) return;
    _onPhone(
      () => alerts.start(
        (payload) => ref.read(openedAlertProvider.notifier).opened(VisitAlertTarget.fromPayload(payload)),
      ),
    );
    ref.listen(authControllerProvider, (_, auth) => _follow(auth), fireImmediately: true);
    ref.listen(appForegroundProvider, (_, isInFront) {
      if (isInFront) unawaited(sync());
    });
    ref.listen(languageProvider, (_, _) => unawaited(sync()));
  }

  void _follow(AsyncValue<SessionUser?> auth) {
    if (auth.isLoading) return;
    final personId = auth.value?.userId;
    if (personId == null) {
      // Without a connection at the start nobody is known yet, but the sign-in is kept, and so are its alerts.
      if (auth.hasError && ref.read(authServiceProvider).signedIn) return;
      _personId = null;
      _onPhone(ref.read(phoneAlertsProvider).clear);
    } else if (personId != _personId) {
      _personId = personId;
      unawaited(sync());
    }
  }

  /// Plans what the server lists now. Without an answer the alerts stay as they are.
  Future<void> sync() async {
    final personId = _personId;
    if (personId == null) return;
    final request = ++_request;
    final List<ComingReminder> coming;
    try {
      coming = await ref.read(visitReminderServiceProvider).coming();
    } catch (_) {
      return;
    }
    await _onPhone(() async {
      if (personId != _personId || request != _request) return;
      await ref.read(phoneAlertsProvider).replaceAll([for (final reminder in coming) visitAlert(reminder, personId)]);
    });
  }

  /// A phone that refuses an alert must not disturb the app; the inbox has every reminder too.
  Future<void> _onPhone(Future<void> Function() work) => _phoneWork = _phoneWork.then((_) => work()).catchError((_) {});
}

final visitRemindersProvider = NotifierProvider<VisitRemindersController, void>(VisitRemindersController.new);
