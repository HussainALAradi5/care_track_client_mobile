import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../constants/texts/reminder_texts.dart';
import '../../interfaces/notifications/phone_alerts.dart';
import '../../models/notifications/phone_alert.dart';

/// The alerts of Android and iOS. No service, account or connection is involved.
class DevicePhoneAlerts implements PhoneAlerts {
  DevicePhoneAlerts(this._plugin);

  static const _icon = 'ic_stat_reminder';
  static const _channel = 'visit_reminders';
  static const _quietChannel = 'visit_reminders_quiet';

  final FlutterLocalNotificationsPlugin _plugin;

  static bool get isOnThisDevice =>
      !kIsWeb && (defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS);

  AndroidFlutterLocalNotificationsPlugin? get _android =>
      _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();

  IOSFlutterLocalNotificationsPlugin? get _ios =>
      _plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();

  @override
  bool get isSupported => true;

  @override
  Future<void> start(void Function(String payload) onOpened) async {
    void opened(NotificationResponse? response) {
      final payload = response?.payload;
      if (payload != null) onOpened(payload);
    }

    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings(_icon),
        // The person is asked later, with a reason.
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
      onDidReceiveNotificationResponse: opened,
    );
    final launch = await _plugin.getNotificationAppLaunchDetails();
    if (launch?.didNotificationLaunchApp ?? false) opened(launch!.notificationResponse);
  }

  @override
  Future<bool> isAllowed() async =>
      await _android?.areNotificationsEnabled() ?? (await _ios?.checkPermissions())?.isEnabled ?? false;

  @override
  Future<void> ask() async {
    await _android?.requestNotificationsPermission();
    await _ios?.requestPermissions(alert: true, sound: true);
  }

  @override
  Future<void> openSettings() => _plugin.openAppNotificationSettings();

  @override
  Future<void> replaceAll(List<PhoneAlert> alerts) async {
    await _plugin.cancelAllPendingNotifications();
    for (final alert in alerts) {
      if (!alert.showAt.isAfter(DateTime.now())) continue;
      await _plugin.zonedSchedule(
        id: alert.id,
        title: alert.title,
        body: alert.body,
        payload: alert.payload,
        scheduledDate: tz.TZDateTime.from(alert.showAt, tz.UTC),
        // An exact minute would need a further permission; Android may be up to an hour late.
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        notificationDetails: _details(alert),
      );
    }
  }

  @override
  Future<void> clear() => _plugin.cancelAll();

  NotificationDetails _details(PhoneAlert alert) => NotificationDetails(
    android: AndroidNotificationDetails(
      // Android decides about sound for each channel, so quiet ones have their own.
      alert.isQuiet ? _quietChannel : _channel,
      alert.isQuiet ? ReminderTexts.quietChannel : ReminderTexts.channel,
      importance: alert.isQuiet ? Importance.low : Importance.high,
      priority: alert.isQuiet ? Priority.low : Priority.high,
      category: AndroidNotificationCategory.reminder,
      styleInformation: BigTextStyleInformation(alert.body),
    ),
    iOS: DarwinNotificationDetails(presentSound: !alert.isQuiet),
  );
}
