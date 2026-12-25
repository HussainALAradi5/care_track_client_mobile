import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_constants.dart';
import '../core/service_providers.dart';
import '../ui/app_foreground_controller.dart';
import 'visit_reminders_controller.dart';

/// Whether the phone lets the app show alerts; null where it has none. Read again when the person comes back from the
/// phone's settings.
final remindersAllowedProvider = FutureProvider.autoDispose<bool?>((ref) async {
  ref.watch(appForegroundProvider);
  final alerts = ref.watch(phoneAlertsProvider);
  return alerts.isSupported ? alerts.isAllowed() : null;
});

/// Asking for the phone's permission, which it lets an app do only once or twice.
class ReminderPermission {
  ReminderPermission(this._ref);

  final Ref _ref;

  /// Once, after the first booking request, and only if the phone doesn't allow alerts yet.
  Future<bool> takeOffer() async {
    final alerts = _ref.read(phoneAlertsProvider);
    final preferences = _ref.read(sharedPreferencesProvider);
    if (!alerts.isSupported || (preferences.getBool(AppConstants.remindersOfferedKey) ?? false)) return false;
    if (await alerts.isAllowed()) return false;
    await preferences.setBool(AppConstants.remindersOfferedKey, true);
    return true;
  }

  /// The phone's own question the first time; later only its settings can change the answer.
  Future<void> turnOn() async {
    final alerts = _ref.read(phoneAlertsProvider);
    final preferences = _ref.read(sharedPreferencesProvider);
    if (preferences.getBool(AppConstants.remindersAskedKey) ?? false) return alerts.openSettings();
    await preferences.setBool(AppConstants.remindersAskedKey, true);
    await alerts.ask();
    _ref.invalidate(remindersAllowedProvider);
    await _ref.read(visitRemindersProvider.notifier).sync();
  }
}

final reminderPermissionProvider = Provider(ReminderPermission.new);
