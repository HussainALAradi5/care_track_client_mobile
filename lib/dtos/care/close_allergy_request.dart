/// POST .../allergies/{allergyId}/close body.
class CloseAllergyRequest {
  const CloseAllergyRequest({required this.reason});

  final String reason;

  Map<String, dynamic> toJson() => {'reason': reason.trim()};
}
