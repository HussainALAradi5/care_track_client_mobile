import '../../enums/care/booking_status.dart';

/// Server BookingDto.
class Booking {
  const Booking({
    required this.id,
    required this.code,
    required this.hospitalId,
    required this.clinicianId,
    required this.startsAt,
    required this.endsAt,
    required this.status,
    required this.version,
    this.patientName = '',
    this.patientDateOfBirth,
    this.clinicianName = '',
    this.rejectionReason,
    this.timeZone,
    this.utcOffsetMinutes,
    this.price,
    this.referralHospitalName,
    this.movesFrom,
    this.movesFromUtcOffsetMinutes,
  });

  final String id;
  final String code;
  final String hospitalId;
  final String clinicianId;
  final DateTime startsAt;
  final DateTime endsAt;
  final BookingStatus status;
  final int version;
  final String patientName;
  final DateTime? patientDateOfBirth;
  final String clinicianName;
  final String? rejectionReason;

  /// The hospital's time zone, and how far its clock is ahead of UTC at the start.
  final String? timeZone;
  final int? utcOffsetMinutes;

  /// What the patient was shown, in BHD; null on those from before prices were kept.
  final double? price;

  /// Where to go instead, when the hospital closed on that day.
  final String? referralHospitalName;

  /// When the visit starts that this request wants to move; null for an ordinary request.
  final DateTime? movesFrom;
  final int? movesFromUtcOffsetMinutes;

  bool get isMove => movesFrom != null;
  bool get waiting => status == BookingStatus.requested;

  factory Booking.fromJson(Map<String, dynamic> json) => Booking(
    id: json['id'] as String,
    code: json['code'] as String,
    hospitalId: json['hospitalId'] as String,
    clinicianId: json['clinicianId'] as String,
    startsAt: DateTime.parse(json['startsAt'] as String).toLocal(),
    endsAt: DateTime.parse(json['endsAt'] as String).toLocal(),
    status: BookingStatus.fromWire(json['status'] as String),
    version: (json['version'] as num).toInt(),
    patientName: json['patientName'] as String? ?? '',
    patientDateOfBirth: json['patientDateOfBirth'] == null
        ? null
        : DateTime.parse(json['patientDateOfBirth'] as String),
    clinicianName: json['clinicianName'] as String? ?? '',
    rejectionReason: json['rejectionReason'] as String?,
    timeZone: json['timeZone'] as String?,
    utcOffsetMinutes: (json['utcOffsetMinutes'] as num?)?.toInt(),
    price: (json['price'] as num?)?.toDouble(),
    referralHospitalName: json['referralHospitalName'] as String?,
    movesFrom: json['movesFrom'] == null ? null : DateTime.parse(json['movesFrom'] as String).toLocal(),
    movesFromUtcOffsetMinutes: (json['movesFromUtcOffsetMinutes'] as num?)?.toInt(),
  );
}
