/// POST .../sessions/{sessionId}/treatments body.
class RecordTreatmentRequest {
  const RecordTreatmentRequest({
    required this.treatmentTypeId,
    required this.description,
    required this.outcome,
    required this.expectedSessionVersion,
  });

  final String treatmentTypeId;
  final String description;
  final String outcome;
  final int expectedSessionVersion;

  Map<String, dynamic> toJson() => {
    'treatmentTypeId': treatmentTypeId,
    'description': description.trim(),
    'outcome': outcome.trim(),
    'expectedSessionVersion': expectedSessionVersion,
  };
}
