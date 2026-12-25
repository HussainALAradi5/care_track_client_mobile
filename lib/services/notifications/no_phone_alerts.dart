import '../../interfaces/notifications/phone_alerts.dart';
import '../../models/notifications/phone_alert.dart';

/// For devices without alerts of their own: nothing happens, and the app doesn't offer them.
class NoPhoneAlerts implements PhoneAlerts {
  const NoPhoneAlerts();

  @override
  bool get isSupported => false;

  @override
  Future<void> start(void Function(String payload) onOpened) async {}

  @override
  Future<bool> isAllowed() async => false;

  @override
  Future<void> ask() async {}

  @override
  Future<void> openSettings() async {}

  @override
  Future<void> replaceAll(List<PhoneAlert> alerts) async {}

  @override
  Future<void> clear() async {}
}
