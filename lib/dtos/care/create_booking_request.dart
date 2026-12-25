/// POST /api/hospitals/{hospitalId}/bookings body (instants in ISO-8601 UTC).
class CreateBookingRequest {
  const CreateBookingRequest({
    required this.clinicianId,
    required this.startsAt,
    required this.endsAt,
    required this.shownPrice,
  });

  final String clinicianId;
  final DateTime startsAt;
  final DateTime endsAt;

  /// The price on the screen; the server refuses the request when it has changed.
  final double? shownPrice;

  Map<String, dynamic> toJson() => {
    'clinicianId': clinicianId,
    'startsAt': startsAt.toUtc().toIso8601String(),
    'endsAt': endsAt.toUtc().toIso8601String(),
    'shownPrice': shownPrice,
  };
}
