import '../../enums/care/family_relative_type.dart';

/// POST .../patients/{patientId}/family-history body (instant in ISO-8601 UTC).
class CreateFamilyHistoryRequest {
  const CreateFamilyHistoryRequest({
    required this.relativeType,
    required this.condition,
    required this.description,
    required this.reportedAt,
  });

  final FamilyRelativeType relativeType;
  final String condition;
  final String description;
  final DateTime reportedAt;

  Map<String, dynamic> toJson() => {
    'relativeType': relativeType.wire,
    'condition': condition.trim(),
    'description': description.trim().isEmpty ? null : description.trim(),
    'reportedAt': reportedAt.toUtc().toIso8601String(),
  };
}
