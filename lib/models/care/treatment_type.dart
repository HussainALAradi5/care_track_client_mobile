import '../../enums/care/treatment_category.dart';

/// Server TreatmentTypeDto: a treatment the hospital offers.
class TreatmentType {
  const TreatmentType({
    required this.id,
    required this.code,
    required this.name,
    required this.category,
    required this.durationMinutes,
  });

  final String id;
  final String code;
  final String name;
  final TreatmentCategory category;
  final int durationMinutes;

  factory TreatmentType.fromJson(Map<String, dynamic> json) => TreatmentType(
    id: json['id'] as String,
    code: json['code'] as String,
    name: json['name'] as String,
    category: TreatmentCategory.fromWire(json['category'] as String),
    durationMinutes: (json['durationMinutes'] as num).toInt(),
  );
}
