/// Server ComingReminderDto: when to remind of a visit. The server works the times out on the hospital's clock.
class ComingReminder {
  const ComingReminder({
    required this.appointmentId,
    required this.hospitalId,
    required this.remindAt,
    required this.isDayBefore,
    required this.startsAt,
    required this.utcOffsetMinutes,
    required this.isQuiet,
    this.aboutPatientId,
  });

  final String appointmentId;
  final String hospitalId;

  /// The child, when the person is reminded as a guardian.
  final String? aboutPatientId;
  final DateTime remindAt;

  /// The evening before, else two evenings before.
  final bool isDayBefore;
  final DateTime startsAt;
  final int utcOffsetMinutes;
  final bool isQuiet;

  factory ComingReminder.fromJson(Map<String, dynamic> json) => ComingReminder(
    appointmentId: json['appointmentId'] as String,
    hospitalId: json['hospitalId'] as String,
    aboutPatientId: json['aboutPatientId'] as String?,
    remindAt: DateTime.parse(json['remindAt'] as String),
    isDayBefore: json['isDayBefore'] as bool,
    startsAt: DateTime.parse(json['startsAt'] as String),
    utcOffsetMinutes: (json['utcOffsetMinutes'] as num).toInt(),
    isQuiet: json['quiet'] as bool,
  );
}
