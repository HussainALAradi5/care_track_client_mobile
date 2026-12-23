/// TestResultValueDto as the server sends it.
Map<String, dynamic> resultValueJson({
  String name = 'Glucose',
  num? number = 7.25,
  String? text,
  num? low = 3.9,
  num? high = 5.6,
  String? unit = 'mmol/L',
  String comparison = 'ABOVE',
}) => {'name': name, 'unit': unit, 'low': low, 'high': high, 'number': number, 'text': text, 'comparison': comparison};

/// TestResultDto as the server sends it to the care team.
Map<String, dynamic> testResultJson({
  int version = 1,
  bool? isUrgent = false,
  String? correctionReason,
  bool reviewed = false,
  String? reviewNote,
  List<Map<String, dynamic>>? values,
  String? findings,
  String? conclusion,
  List<Map<String, dynamic>> files = const [],
}) => {
  'version': version,
  'sentByName': 'Lina Lab',
  'sentAt': '2026-11-05T11:00:00Z',
  'values': values ?? [resultValueJson()],
  'findings': findings,
  'conclusion': conclusion,
  'isUrgent': isUrgent,
  'correctionReason': correctionReason,
  'reviewedAt': reviewed ? '2026-11-05T12:00:00Z' : null,
  'reviewedByName': reviewed ? 'Dana Doctor' : null,
  'reviewNote': reviewNote,
  'files': files,
};

/// TestOrderDto as the server sends it to the care team.
Map<String, dynamic> testOrderJson({
  String id = 'to1',
  String testName = 'Blood sugar',
  String status = 'ORDERED',
  String resultState = 'NONE',
  String? priority = 'ROUTINE',
  String orderedById = 'u2',
  String? question = 'Diabetes?',
  String? preparation = 'Do not eat for 8 hours',
  String? closeReason,
  List<Map<String, dynamic>> results = const [],
}) => {
  'id': id,
  'code': 'TO-1',
  'hospitalId': 'h1',
  'hospitalName': 'Dev Hospital',
  'sessionId': 's1',
  'patientId': 'p1',
  'patientName': 'Rana Patient',
  'patientDateOfBirth': '1990-02-03',
  'testTypeId': 'type1',
  'testName': testName,
  'kind': 'LABORATORY',
  'preparation': preparation,
  'priority': priority,
  'question': question,
  'orderedById': orderedById,
  'orderedByName': 'Dana Doctor',
  'orderedAt': '2026-11-05T09:10:00Z',
  'status': status,
  'startedAt': null,
  'startedByName': null,
  'closedAt': closeReason == null ? null : '2026-11-05T10:00:00Z',
  'closedByName': closeReason == null ? null : 'Lina Lab',
  'closeReason': closeReason,
  'resultState': resultState,
  'results': results,
  'expectedValues': null,
};

/// A test with a result nobody has reviewed.
Map<String, dynamic> waitingTestJson({int version = 1, bool isUrgent = false, String id = 'to1'}) => testOrderJson(
  id: id,
  status: 'RESULTED',
  resultState: 'WAITING_FOR_REVIEW',
  results: [testResultJson(version: version, isUrgent: isUrgent)],
);

/// A test whose result a doctor reviewed.
Map<String, dynamic> reviewedTestJson({String? note}) => testOrderJson(
  status: 'RESULTED',
  resultState: 'REVIEWED',
  results: [testResultJson(reviewed: true, reviewNote: note)],
);

/// The patient's copy: no question, priority, urgency or reasons.
Map<String, dynamic> myTestJson({
  String status = 'ORDERED',
  String resultState = 'NONE',
  List<Map<String, dynamic>> results = const [],
}) => testOrderJson(status: status, resultState: resultState, priority: null, question: null, results: results);

/// TestTypeDto as the server sends it.
Map<String, dynamic> testTypeJson({
  String id = 'type1',
  String name = 'Blood sugar',
  String kind = 'LABORATORY',
  String? preparation = 'Do not eat for 8 hours',
}) => {
  'id': id,
  'kind': kind,
  'name': name,
  'preparation': preparation,
  'isActive': true,
  'version': 0,
  'values': const <Object?>[],
};
