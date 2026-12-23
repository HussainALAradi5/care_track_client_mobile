/// One medicine in the body of a new prescription.
class PrescriptionItemRequest {
  const PrescriptionItemRequest({
    required this.medicineId,
    required this.dose,
    required this.route,
    required this.frequency,
    required this.durationDays,
    required this.quantity,
  });

  final String medicineId;
  final String dose;
  final String route;
  final String frequency;
  final int durationDays;
  final num quantity;

  Map<String, dynamic> toJson() => {
    'medicineId': medicineId,
    'dose': dose.trim(),
    'route': route.trim(),
    'frequency': frequency.trim(),
    'durationDays': durationDays,
    'quantity': quantity,
  };
}
