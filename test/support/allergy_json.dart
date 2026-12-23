/// AllergyDto as the server sends it.
Map<String, dynamic> allergyJson({
  String id = 'al1',
  String kind = 'GROUP',
  String name = 'Penicillins',
  String? reaction = 'Rash',
  String severity = 'SEVERE',
  String? closeReason,
}) => {
  'id': id,
  'kind': kind,
  'name': name,
  'ingredientId': kind == 'INGREDIENT' ? 'in1' : null,
  'groupId': kind == 'GROUP' ? 'g1' : null,
  'reaction': reaction,
  'severity': severity,
  'isActive': closeReason == null,
  'recordedByName': 'Dana Doctor',
  'recordedAt': '2026-10-01T09:00:00Z',
  'closedByName': closeReason == null ? null : 'Omar Next',
  'closedAt': closeReason == null ? null : '2026-11-02T09:00:00Z',
  'closeReason': closeReason,
};

/// AllergyOverviewDto as the server sends it: an active allergy decides the state.
Map<String, dynamic> allergyOverviewJson(List<Map<String, dynamic>> allergies, {bool asked = true}) {
  final recorded = allergies.any((a) => a['isActive'] as bool);
  final confirmed = !recorded && asked;
  return {
    'state': recorded ? 'RECORDED' : (asked ? 'NONE_KNOWN' : 'NOT_ASKED'),
    'confirmedByName': confirmed ? 'Dana Doctor' : null,
    'confirmedAt': confirmed ? '2026-11-01T09:00:00Z' : null,
    'allergies': allergies,
  };
}

/// MedicineAllergyDto as the server sends it.
Map<String, dynamic> medicineAllergyJson({
  String medicineId = 'med1',
  String result = 'NO_MATCH',
  List<Map<String, dynamic>> allergies = const [],
}) => {'medicineId': medicineId, 'medicineName': 'Medicine', 'result': result, 'allergies': allergies};
