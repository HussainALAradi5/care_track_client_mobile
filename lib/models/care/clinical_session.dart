import '../../enums/care/clinical_session_status.dart';

/// Server ClinicalSessionDto: one visit from its start to the finished summary.
class ClinicalSession {
  const ClinicalSession({
    required this.id,
    required this.appointmentId,
    required this.patientId,
    required this.responsibleClinicianId,
    required this.status,
    required this.version,
    this.patientName = '',
    this.responsibleClinicianName = '',
    this.roomName,
    this.startedAt,
    this.completedAt,
    this.summary,
  });

  final String id;
  final String appointmentId;
  final String patientId;

  /// Only this doctor records, hands over and finishes; a handover changes it.
  final String responsibleClinicianId;
  final ClinicalSessionStatus status;
  final int version;
  final String patientName;
  final String responsibleClinicianName;
  final String? roomName;
  final DateTime? startedAt;
  final DateTime? completedAt;

  /// Null until the visit is finished.
  final String? summary;

  bool get isOpen => status == ClinicalSessionStatus.inProgress;
  bool get isFinished => status == ClinicalSessionStatus.completed;

  static DateTime? _optionalDate(Object? value) => value == null ? null : DateTime.parse(value as String).toLocal();

  factory ClinicalSession.fromJson(Map<String, dynamic> json) => ClinicalSession(
    id: json['id'] as String,
    appointmentId: json['appointmentId'] as String,
    patientId: json['patientId'] as String,
    responsibleClinicianId: json['responsibleClinicianId'] as String,
    status: ClinicalSessionStatus.fromWire(json['status'] as String),
    version: (json['version'] as num).toInt(),
    patientName: json['patientName'] as String? ?? '',
    responsibleClinicianName: json['responsibleClinicianName'] as String? ?? '',
    roomName: json['roomName'] as String?,
    startedAt: _optionalDate(json['startedAt']),
    completedAt: _optionalDate(json['completedAt']),
    summary: json['summary'] as String?,
  );
}
