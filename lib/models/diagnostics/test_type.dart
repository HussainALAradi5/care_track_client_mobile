import '../../enums/diagnostics/test_kind.dart';

/// Server TestTypeDto: a test the hospital offers, with what ordering it needs.
class TestType {
  const TestType({required this.id, required this.kind, required this.name, this.preparation});

  final String id;
  final TestKind kind;
  final String name;

  /// What the patient has to do before the test.
  final String? preparation;

  factory TestType.fromJson(Map<String, dynamic> json) => TestType(
    id: json['id'] as String,
    kind: TestKind.fromWire(json['kind'] as String),
    name: json['name'] as String,
    preparation: json['preparation'] as String?,
  );
}
