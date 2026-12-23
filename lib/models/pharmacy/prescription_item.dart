import '../../enums/pharmacy/medicine_form.dart';

/// Server PrescriptionItemDto: one medicine of a prescription, how to take it, and how much was collected.
class PrescriptionItem {
  const PrescriptionItem({
    required this.id,
    required this.medicineName,
    required this.strength,
    required this.form,
    required this.dose,
    required this.route,
    required this.frequency,
    required this.durationDays,
    required this.quantity,
    required this.collectedQuantity,
    required this.remainingQuantity,
    this.allergyReason,
  });

  final String id;
  final String medicineName;
  final String strength;
  final MedicineForm form;
  final String dose;
  final String route;
  final String frequency;
  final int durationDays;

  /// Amounts have up to three decimals.
  final num quantity;
  final num collectedQuantity;
  final num remainingQuantity;

  /// Why the doctor prescribed it despite an allergy. For staff only: the server leaves it empty for the patient.
  final String? allergyReason;

  factory PrescriptionItem.fromJson(Map<String, dynamic> json) => PrescriptionItem(
    id: json['id'] as String,
    medicineName: json['medicineName'] as String,
    strength: json['strength'] as String,
    form: MedicineForm.fromWire(json['form'] as String),
    dose: json['dose'] as String,
    route: json['route'] as String,
    frequency: json['frequency'] as String,
    durationDays: (json['durationDays'] as num).toInt(),
    quantity: json['quantity'] as num,
    collectedQuantity: json['collectedQuantity'] as num,
    remainingQuantity: json['remainingQuantity'] as num,
    allergyReason: json['allergyReason'] as String?,
  );
}
