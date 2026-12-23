import '../../enums/care/medical_history_status.dart';

/// Server MedicalHistoryEntryDto: one condition of the patient's own.
class MedicalHistoryEntry {
  const MedicalHistoryEntry({
    required this.id,
    required this.condition,
    required this.status,
    required this.createdAt,
    this.description,
    this.onsetDate,
  });

  final String id;
  final String condition;
  final MedicalHistoryStatus status;
  final DateTime createdAt;
  final String? description;

  /// A calendar day, when it is known.
  final DateTime? onsetDate;

  factory MedicalHistoryEntry.fromJson(Map<String, dynamic> json) => MedicalHistoryEntry(
    id: json['id'] as String,
    condition: json['condition'] as String,
    status: MedicalHistoryStatus.fromWire(json['status'] as String),
    createdAt: DateTime.parse(json['createdAt'] as String).toLocal(),
    description: json['description'] as String?,
    onsetDate: json['onsetDate'] == null ? null : DateTime.parse(json['onsetDate'] as String),
  );
}
