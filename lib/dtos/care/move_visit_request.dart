/// POST .../appointments/{appointmentId}/move body (instants in ISO-8601 UTC).
class MoveVisitRequest {
  const MoveVisitRequest({
    required this.startsAt,
    required this.endsAt,
    required this.shownPrice,
    required this.expectedVersion,
  });

  final DateTime startsAt;
  final DateTime endsAt;

  /// The price on the screen; the server refuses the request when it has changed.
  final double? shownPrice;
  final int expectedVersion;

  Map<String, dynamic> toJson() => {
    'startsAt': startsAt.toUtc().toIso8601String(),
    'endsAt': endsAt.toUtc().toIso8601String(),
    'shownPrice': shownPrice,
    'expectedVersion': expectedVersion,
  };
}
