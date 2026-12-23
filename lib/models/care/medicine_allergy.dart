import '../../enums/care/medicine_allergy_result.dart';
import 'allergy.dart';

/// Server MedicineAllergyDto: one medicine compared with the patient's allergies, and those it matches.
class MedicineAllergy {
  const MedicineAllergy({required this.medicineId, required this.result, required this.allergies});

  final String medicineId;
  final MedicineAllergyResult result;
  final List<Allergy> allergies;

  /// Prescribing it needs a written reason.
  bool get isMatch => result == MedicineAllergyResult.match || result == MedicineAllergyResult.related;

  factory MedicineAllergy.fromJson(Map<String, dynamic> json) => MedicineAllergy(
    medicineId: json['medicineId'] as String,
    result: MedicineAllergyResult.fromWire(json['result'] as String),
    allergies: [for (final a in json['allergies'] as List<dynamic>) Allergy.fromJson(a as Map<String, dynamic>)],
  );
}
