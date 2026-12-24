import '../../enums/pharmacy/medicine_control.dart';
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
    required this.control,
    this.collectNow,
    this.restOn,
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
  final MedicineControl control;

  /// The most that may be collected today, for a semi-controlled medicine that is not all collected; else null.
  final num? collectNow;

  /// The day more may be collected; null when nothing waits.
  final DateTime? restOn;

  /// Why the doctor prescribed it despite an allergy. For staff only: the server leaves it empty for the patient.
  final String? allergyReason;

  bool get isSemiControlled => control == MedicineControl.semiControlled;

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
    control: MedicineControl.fromWire(json['control'] as String),
    collectNow: json['collectNow'] as num?,
    restOn: json['restOn'] == null ? null : DateTime.parse(json['restOn'] as String),
    allergyReason: json['allergyReason'] as String?,
  );
}
