import '../../enums/care/medical_history_status.dart';
import '../../utilities/time/dates.dart';

/// POST .../patients/{patientId}/medical-history body.
class CreateMedicalHistoryRequest {
  const CreateMedicalHistoryRequest({
    required this.condition,
    required this.description,
    required this.onsetDate,
    required this.status,
  });

  final String condition;
  final String description;
  final DateTime? onsetDate;
  final MedicalHistoryStatus status;

  Map<String, dynamic> toJson() => {
    'condition': condition.trim(),
    'description': description.trim().isEmpty ? null : description.trim(),
    'onsetDate': onsetDate == null ? null : isoDay(onsetDate!),
    'status': status.wire,
  };
}
