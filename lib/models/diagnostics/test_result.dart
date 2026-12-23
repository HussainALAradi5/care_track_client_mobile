import 'test_file.dart';
import 'test_result_value.dart';

/// Server TestResultDto: one version of a result. A correction is a new version, so earlier ones stay readable.
class TestResult {
  const TestResult({
    required this.version,
    required this.sentByName,
    required this.sentAt,
    required this.values,
    this.findings,
    this.conclusion,
    this.isUrgent = false,
    this.correctionReason,
    this.reviewedAt,
    this.reviewedByName,
    this.reviewNote,
    this.files = const [],
  });

  final int version;
  final String sentByName;
  final DateTime sentAt;

  /// Laboratory only; an imaging result has [findings] and a [conclusion].
  final List<TestResultValue> values;
  final String? findings;
  final String? conclusion;

  /// For staff only, like [correctionReason]: the server leaves both empty for the patient.
  final bool isUrgent;
  final String? correctionReason;
  final DateTime? reviewedAt;
  final String? reviewedByName;

  /// What the doctor wrote for the patient.
  final String? reviewNote;

  /// Imaging only, in the order they are shown.
  final List<TestFile> files;

  factory TestResult.fromJson(Map<String, dynamic> json) => TestResult(
    version: (json['version'] as num).toInt(),
    sentByName: json['sentByName'] as String,
    sentAt: DateTime.parse(json['sentAt'] as String).toLocal(),
    values: [
      for (final value in json['values'] as List<dynamic>? ?? const [])
        TestResultValue.fromJson(value as Map<String, dynamic>),
    ],
    findings: json['findings'] as String?,
    conclusion: json['conclusion'] as String?,
    isUrgent: json['isUrgent'] as bool? ?? false,
    correctionReason: json['correctionReason'] as String?,
    reviewedAt: json['reviewedAt'] == null ? null : DateTime.parse(json['reviewedAt'] as String).toLocal(),
    reviewedByName: json['reviewedByName'] as String?,
    reviewNote: json['reviewNote'] as String?,
    files: [
      for (final file in json['files'] as List<dynamic>? ?? const []) TestFile.fromJson(file as Map<String, dynamic>),
    ],
  );
}
