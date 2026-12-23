import '../../enums/care/allergy_kind.dart';
import '../../enums/care/allergy_severity.dart';

/// Server AllergyDto: one thing the patient is allergic to.
class Allergy {
  const Allergy({
    required this.id,
    required this.kind,
    required this.name,
    required this.severity,
    required this.isActive,
    required this.recordedByName,
    required this.recordedAt,
    this.reaction,
    this.closedByName,
    this.closedAt,
    this.closeReason,
  });

  final String id;
  final AllergyKind kind;
  final String name;
  final AllergySeverity severity;
  final bool isActive;
  final String recordedByName;
  final DateTime recordedAt;
  final String? reaction;

  /// Set together, once it is closed.
  final String? closedByName;
  final DateTime? closedAt;
  final String? closeReason;

  factory Allergy.fromJson(Map<String, dynamic> json) => Allergy(
    id: json['id'] as String,
    kind: AllergyKind.fromWire(json['kind'] as String),
    name: json['name'] as String,
    severity: AllergySeverity.fromWire(json['severity'] as String),
    isActive: json['isActive'] as bool,
    recordedByName: json['recordedByName'] as String,
    recordedAt: DateTime.parse(json['recordedAt'] as String).toLocal(),
    reaction: json['reaction'] as String?,
    closedByName: json['closedByName'] as String?,
    closedAt: json['closedAt'] == null ? null : DateTime.parse(json['closedAt'] as String).toLocal(),
    closeReason: json['closeReason'] as String?,
  );
}
