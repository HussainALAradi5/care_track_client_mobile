import '../../enums/care/allergy_kind.dart';
import '../../enums/care/allergy_severity.dart';

/// POST .../patients/{patientId}/allergies body: exactly one of an ingredient, a group and a written name.
class CreateAllergyRequest {
  const CreateAllergyRequest({
    required this.kind,
    required this.severity,
    required this.reaction,
    this.subjectId,
    this.writtenName = '',
  });

  final AllergyKind kind;

  /// The ingredient or group.
  final String? subjectId;
  final String writtenName;
  final String reaction;
  final AllergySeverity severity;

  Map<String, dynamic> toJson() => {
    'ingredientId': kind == AllergyKind.ingredient ? subjectId : null,
    'groupId': kind == AllergyKind.group ? subjectId : null,
    'writtenName': kind == AllergyKind.written ? writtenName.trim() : null,
    'reaction': reaction.trim().isEmpty ? null : reaction.trim(),
    'severity': severity.wire,
  };
}
