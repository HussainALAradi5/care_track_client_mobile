/// One medicine in the body of a new prescription.
class PrescriptionItemRequest {
  const PrescriptionItemRequest({
    required this.medicineId,
    required this.dose,
    required this.route,
    required this.frequency,
    required this.durationDays,
    required this.quantity,
    this.allergyReason = '',
    this.allergyIds = const [],
  });

  final String medicineId;
  final String dose;
  final String route;
  final String frequency;
  final int durationDays;
  final num quantity;

  /// Why it is needed despite an allergy; sent only when there is one.
  final String allergyReason;

  /// The matching allergies the doctor saw when writing it; it covers no others.
  final List<String> allergyIds;

  Map<String, dynamic> toJson() => {
    'medicineId': medicineId,
    'dose': dose.trim(),
    'route': route.trim(),
    'frequency': frequency.trim(),
    'durationDays': durationDays,
    'quantity': quantity,
    if (allergyReason.trim().isNotEmpty) ...{'allergyReason': allergyReason.trim(), 'allergyIds': allergyIds},
  };
}
