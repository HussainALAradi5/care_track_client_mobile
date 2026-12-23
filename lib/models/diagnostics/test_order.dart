import '../../enums/diagnostics/test_kind.dart';
import '../../enums/diagnostics/test_order_status.dart';
import '../../enums/diagnostics/test_priority.dart';
import '../../enums/diagnostics/test_result_state.dart';
import 'test_result.dart';

/// Server TestOrderDto: one test a doctor ordered, with its results.
class TestOrder {
  const TestOrder({
    required this.id,
    required this.hospitalId,
    required this.hospitalName,
    required this.sessionId,
    required this.patientId,
    required this.patientName,
    required this.testName,
    required this.kind,
    required this.orderedById,
    required this.orderedByName,
    required this.orderedAt,
    required this.status,
    required this.resultState,
    required this.results,
    this.patientDateOfBirth,
    this.preparation,
    this.priority,
    this.question,
    this.closedByName,
    this.closeReason,
  });

  final String id;
  final String hospitalId;
  final String hospitalName;
  final String sessionId;
  final String patientId;
  final String patientName;
  final DateTime? patientDateOfBirth;
  final String testName;
  final TestKind kind;

  /// What the patient has to do before the test.
  final String? preparation;

  /// For staff only, like [question], [closedByName] and [closeReason]: the server leaves them empty for the patient.
  final TestPriority? priority;
  final String? question;
  final String orderedById;
  final String orderedByName;
  final DateTime orderedAt;
  final TestOrderStatus status;

  final String? closedByName;

  /// Why it was cancelled or could not be done.
  final String? closeReason;
  final TestResultState resultState;

  /// Newest first. The patient gets only one a doctor reviewed.
  final List<TestResult> results;

  TestResult? get latest => results.firstOrNull;
  List<TestResult> get earlier => results.skip(1).toList();

  /// No doctor has reviewed the latest version.
  bool get needsReview => resultState == TestResultState.waitingForReview || resultState == TestResultState.correcting;

  factory TestOrder.fromJson(Map<String, dynamic> json) => TestOrder(
    id: json['id'] as String,
    hospitalId: json['hospitalId'] as String,
    hospitalName: json['hospitalName'] as String,
    sessionId: json['sessionId'] as String,
    patientId: json['patientId'] as String,
    patientName: json['patientName'] as String,
    patientDateOfBirth: json['patientDateOfBirth'] == null
        ? null
        : DateTime.parse(json['patientDateOfBirth'] as String),
    testName: json['testName'] as String,
    kind: TestKind.fromWire(json['kind'] as String),
    preparation: json['preparation'] as String?,
    priority: json['priority'] == null ? null : TestPriority.fromWire(json['priority'] as String),
    question: json['question'] as String?,
    orderedById: json['orderedById'] as String,
    orderedByName: json['orderedByName'] as String,
    orderedAt: DateTime.parse(json['orderedAt'] as String).toLocal(),
    status: TestOrderStatus.fromWire(json['status'] as String),
    closedByName: json['closedByName'] as String?,
    closeReason: json['closeReason'] as String?,
    resultState: TestResultState.fromWire(json['resultState'] as String),
    results: [
      for (final result in json['results'] as List<dynamic>? ?? const [])
        TestResult.fromJson(result as Map<String, dynamic>),
    ],
  );
}
