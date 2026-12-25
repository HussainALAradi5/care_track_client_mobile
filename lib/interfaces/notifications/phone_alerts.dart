import '../../models/notifications/phone_alert.dart';

/// Alerts that the phone shows by itself at a set time, also while the app is closed.
abstract interface class PhoneAlerts {
  /// Whether this device has them at all.
  bool get isSupported;

  /// Must come before everything else. [onOpened] hears the payload of an alert the person tapped, also of the one
  /// that opened the app.
  Future<void> start(void Function(String payload) onOpened);

  Future<bool> isAllowed();

  /// Shows the phone's own question; the phone stops showing it after a refusal.
  Future<void> ask();

  Future<void> openSettings();

  /// These instead of all that were planned before. Alerts already on the screen stay.
  Future<void> replaceAll(List<PhoneAlert> alerts);

  /// Takes away the planned ones and those on the screen.
  Future<void> clear();
}
