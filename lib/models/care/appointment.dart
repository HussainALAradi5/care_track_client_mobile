import '../../enums/care/appointment_room_source.dart';
import '../../enums/care/appointment_status.dart';
import '../../enums/care/cancellation_asked_by.dart';
import '../../enums/identity/user_type.dart';
import 'move_request.dart';

/// Server AppointmentDto, with where the visit happens: Hospital, the clinician's department and the room.
class Appointment {
  const Appointment({
    required this.id,
    required this.code,
    required this.hospitalId,
    required this.clinicianId,
    required this.startsAt,
    required this.endsAt,
    required this.cancellationDeadlineAt,
    required this.createdAt,
    required this.status,
    required this.version,
    this.patientId = '',
    this.patientName = '',
    this.patientDateOfBirth,
    this.clinicianName = '',
    this.hospitalName = '',
    this.clinicianType,
    this.departmentName,
    this.roomName,
    this.roomSource,
    this.checkedInAt,
    this.noShowAt,
    this.noShowReason,
    this.notSeenAt,
    this.notSeenReason,
    this.timeZone,
    this.utcOffsetMinutes,
    this.price,
    this.cancellationReason,
    this.cancelledByHospital = false,
    this.cancellationAskedBy,
    this.referralHospitalName,
    this.moveRequest,
    this.movedToAppointmentId,
    this.movedTo,
    this.movedToUtcOffsetMinutes,
  });

  final String id;
  final String code;
  final String hospitalId;
  final String clinicianId;
  final DateTime startsAt;
  final DateTime endsAt;
  final DateTime cancellationDeadlineAt;

  /// Confirmation time: the cancellation window opens here.
  final DateTime createdAt;
  final AppointmentStatus status;
  final int version;
  final String patientId;
  final String patientName;
  final DateTime? patientDateOfBirth;
  final String clinicianName;
  final String hospitalName;
  final UserType? clinicianType;

  /// The clinician's department at this Hospital, when they are assigned to one.
  final String? departmentName;

  /// The session's room once the visit has one, else the clinician's planned room at the start time, else null.
  final String? roomName;
  final AppointmentRoomSource? roomSource;
  final DateTime? checkedInAt;
  final DateTime? noShowAt;
  final String? noShowReason;
  final DateTime? notSeenAt;
  final String? notSeenReason;

  /// The hospital's time zone, and how far its clock is ahead of UTC at the start.
  final String? timeZone;
  final int? utcOffsetMinutes;

  /// What the patient was shown, in BHD; null on those from before prices were kept.
  final double? price;
  final String? cancellationReason;

  /// Set only when staff cancelled this one visit.
  final CancellationAskedBy? cancellationAskedBy;

  /// The hospital closed on that day, and perhaps named another one to go to.
  final bool cancelledByHospital;
  final String? referralHospitalName;

  /// The open request for another time.
  final MoveRequest? moveRequest;

  /// The visit that replaced this one, and when it starts.
  final String? movedToAppointmentId;
  final DateTime? movedTo;
  final int? movedToUtcOffsetMinutes;

  /// Whether the patient can still cancel it, or ask for another time.
  bool canChangeAt(DateTime now) => scheduled && cancellationDeadlineAt.isAfter(now);

  bool get scheduled => status == AppointmentStatus.scheduled;

  static DateTime? _optionalDate(Object? value) => value == null ? null : DateTime.parse(value as String).toLocal();

  factory Appointment.fromJson(Map<String, dynamic> json) => Appointment(
    id: json['id'] as String,
    code: json['code'] as String,
    hospitalId: json['hospitalId'] as String,
    clinicianId: json['clinicianId'] as String,
    startsAt: DateTime.parse(json['startsAt'] as String).toLocal(),
    endsAt: DateTime.parse(json['endsAt'] as String).toLocal(),
    cancellationDeadlineAt: DateTime.parse(json['cancellationDeadlineAt'] as String).toLocal(),
    createdAt: DateTime.parse(json['createdAt'] as String).toLocal(),
    status: AppointmentStatus.fromWire(json['status'] as String),
    version: (json['version'] as num).toInt(),
    patientId: json['patientId'] as String? ?? '',
    patientName: json['patientName'] as String? ?? '',
    patientDateOfBirth: _optionalDate(json['patientDateOfBirth']),
    clinicianName: json['clinicianName'] as String? ?? '',
    hospitalName: json['hospitalName'] as String? ?? '',
    clinicianType: json['clinicianType'] == null ? null : UserType.fromWire(json['clinicianType'] as String),
    departmentName: json['departmentName'] as String?,
    roomName: json['roomName'] as String?,
    roomSource: AppointmentRoomSource.fromWire(json['roomSource'] as String?),
    checkedInAt: _optionalDate(json['checkedInAt']),
    noShowAt: _optionalDate(json['noShowAt']),
    noShowReason: json['noShowReason'] as String?,
    notSeenAt: _optionalDate(json['notSeenAt']),
    notSeenReason: json['notSeenReason'] as String?,
    timeZone: json['timeZone'] as String?,
    utcOffsetMinutes: (json['utcOffsetMinutes'] as num?)?.toInt(),
    price: (json['price'] as num?)?.toDouble(),
    referralHospitalName: json['referralHospitalName'] as String?,
    cancellationReason: json['cancellationReason'] as String?,
    cancelledByHospital: json['cancelledByHospital'] as bool? ?? false,
    cancellationAskedBy: CancellationAskedBy.fromWire(json['cancellationAskedBy'] as String?),
    moveRequest: json['moveRequest'] == null ? null : MoveRequest.fromJson(json['moveRequest'] as Map<String, dynamic>),
    movedToAppointmentId: json['movedToAppointmentId'] as String?,
    movedTo: _optionalDate(json['movedTo']),
    movedToUtcOffsetMinutes: (json['movedToUtcOffsetMinutes'] as num?)?.toInt(),
  );
}
