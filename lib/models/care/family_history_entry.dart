import '../../enums/care/family_relative_type.dart';

/// Server FamilyHistoryEntryDto: one condition of a relative.
class FamilyHistoryEntry {
  const FamilyHistoryEntry({
    required this.id,
    required this.relativeType,
    required this.condition,
    required this.reportedAt,
    this.description,
  });

  final String id;
  final FamilyRelativeType relativeType;
  final String condition;
  final DateTime reportedAt;
  final String? description;

  factory FamilyHistoryEntry.fromJson(Map<String, dynamic> json) => FamilyHistoryEntry(
    id: json['id'] as String,
    relativeType: FamilyRelativeType.fromWire(json['relativeType'] as String),
    condition: json['condition'] as String,
    reportedAt: DateTime.parse(json['reportedAt'] as String).toLocal(),
    description: json['description'] as String?,
  );
}
