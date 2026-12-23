/// Server SessionTreatmentDto: one treatment done during a visit.
class SessionTreatment {
  const SessionTreatment({
    required this.id,
    required this.treatmentTypeName,
    required this.performedByName,
    required this.performedAt,
    required this.description,
    required this.outcome,
  });

  final String id;
  final String treatmentTypeName;
  final String performedByName;
  final DateTime performedAt;
  final String description;
  final String outcome;

  factory SessionTreatment.fromJson(Map<String, dynamic> json) => SessionTreatment(
    id: json['id'] as String,
    treatmentTypeName: json['treatmentTypeName'] as String? ?? '',
    performedByName: json['performedByName'] as String? ?? '',
    performedAt: DateTime.parse(json['performedAt'] as String).toLocal(),
    description: json['description'] as String,
    outcome: json['outcome'] as String,
  );
}
