import '../../enums/care/allergy_state.dart';
import 'allergy.dart';

/// Server AllergyOverviewDto: whether anybody asked, and the allergies. Closed ones are there for the care team only.
class AllergyOverview {
  const AllergyOverview({required this.state, required this.allergies, this.confirmedByName, this.confirmedAt});

  final AllergyState state;
  final List<Allergy> allergies;

  /// Who asked and heard of none; set only when none are known.
  final String? confirmedByName;
  final DateTime? confirmedAt;

  Iterable<Allergy> get active => allergies.where((a) => a.isActive);

  factory AllergyOverview.fromJson(Map<String, dynamic> json) => AllergyOverview(
    state: AllergyState.fromWire(json['state'] as String),
    allergies: [for (final a in json['allergies'] as List<dynamic>) Allergy.fromJson(a as Map<String, dynamic>)],
    confirmedByName: json['confirmedByName'] as String?,
    confirmedAt: json['confirmedAt'] == null ? null : DateTime.parse(json['confirmedAt'] as String).toLocal(),
  );
}
