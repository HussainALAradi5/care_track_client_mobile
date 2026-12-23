/// POST .../prescriptions/{prescriptionId}/cancel body.
class CancelPrescriptionRequest {
  const CancelPrescriptionRequest({required this.reason});

  final String reason;

  Map<String, dynamic> toJson() => {'reason': reason.trim()};
}
