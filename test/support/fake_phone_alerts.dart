import 'package:care_track_client_mobile/interfaces/notifications/phone_alerts.dart';
import 'package:care_track_client_mobile/models/notifications/phone_alert.dart';

/// A phone that remembers what it was told.
class FakePhoneAlerts implements PhoneAlerts {
  FakePhoneAlerts({this.allowed = false, this.isSupported = true, this.openedWith});

  bool allowed;

  /// The payload of the alert that started the app.
  final String? openedWith;
  List<PhoneAlert> planned = const [];
  var cleared = 0;
  var asked = 0;
  var settingsOpened = 0;
  void Function(String payload)? tap;

  @override
  final bool isSupported;

  @override
  Future<void> start(void Function(String payload) onOpened) async {
    tap = onOpened;
    if (openedWith != null) onOpened(openedWith!);
  }

  @override
  Future<bool> isAllowed() async => allowed;

  @override
  Future<void> ask() async {
    asked++;
    allowed = true;
  }

  @override
  Future<void> openSettings() async => settingsOpened++;

  @override
  Future<void> replaceAll(List<PhoneAlert> alerts) async => planned = alerts;

  @override
  Future<void> clear() async {
    cleared++;
    planned = const [];
  }
}

Map<String, dynamic> reminderJson({
  String appointmentId = '11111111-0000-4000-8000-000000000001',
  bool isDayBefore = true,
  String? child,
  bool isQuiet = false,
}) => {
  'appointmentId': appointmentId,
  'hospitalId': 'h2',
  'aboutPatientId': child,
  'remindAt': '2027-01-06T15:00:00Z',
  'isDayBefore': isDayBefore,
  'startsAt': '2027-01-07T07:00:00Z',
  'utcOffsetMinutes': 180,
  'quiet': isQuiet,
};
