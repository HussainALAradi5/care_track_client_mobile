import '../../dtos/pharmacy/prescription_item_request.dart';
import '../../enums/pharmacy/medicine_control.dart';
import '../../validations/pharmacy/prescription_amounts.dart';
import '../ui/search_option.dart';

/// One medicine as it is being typed; [key] tells the cards apart before a medicine is chosen.
class PrescriptionDraftItem {
  const PrescriptionDraftItem({
    required this.key,
    this.medicine,
    this.dose = '',
    this.route = '',
    this.frequency = '',
    this.days = '',
    this.amount = '',
    this.allergyReason = '',
    this.allergyIds = const [],
  });

  final int key;
  final SearchOption? medicine;
  final String dose;
  final String route;
  final String frequency;
  final String days;
  final String amount;

  /// Why it is needed although it matches an allergy.
  final String allergyReason;

  /// The matching allergies on screen when the reason was written or confirmed.
  final List<String> allergyIds;

  bool get isControlled => medicine?.control == MedicineControl.controlled;
  bool get isSemiControlled => medicine?.control == MedicineControl.semiControlled;

  /// A controlled medicine is never prescribed here.
  bool get isComplete =>
      medicine != null &&
      !isControlled &&
      dose.trim().isNotEmpty &&
      route.trim().isNotEmpty &&
      frequency.trim().isNotEmpty &&
      parseDays(days) != null &&
      parseAmount(amount) != null;

  /// Only for a complete item.
  PrescriptionItemRequest toRequest() => PrescriptionItemRequest(
    medicineId: medicine!.id,
    dose: dose,
    route: route,
    frequency: frequency,
    durationDays: parseDays(days)!,
    quantity: parseAmount(amount)!,
    allergyReason: allergyReason,
    allergyIds: allergyIds,
  );

  PrescriptionDraftItem copyWith({
    SearchOption? medicine,
    String? dose,
    String? route,
    String? frequency,
    String? days,
    String? amount,
    String? allergyReason,
    List<String>? allergyIds,
  }) => PrescriptionDraftItem(
    key: key,
    medicine: medicine ?? this.medicine,
    dose: dose ?? this.dose,
    route: route ?? this.route,
    frequency: frequency ?? this.frequency,
    days: days ?? this.days,
    amount: amount ?? this.amount,
    allergyReason: allergyReason ?? this.allergyReason,
    allergyIds: allergyIds ?? this.allergyIds,
  );
}
