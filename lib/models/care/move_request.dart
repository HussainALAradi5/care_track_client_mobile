/// Server MoveRequestDto: the open request for another time for a visit.
class MoveRequest {
  const MoveRequest({required this.bookingId, required this.version, required this.startsAt, this.utcOffsetMinutes});

  final String bookingId;

  /// What withdrawing it needs.
  final int version;
  final DateTime startsAt;
  final int? utcOffsetMinutes;

  factory MoveRequest.fromJson(Map<String, dynamic> json) => MoveRequest(
    bookingId: json['bookingId'] as String,
    version: (json['version'] as num).toInt(),
    startsAt: DateTime.parse(json['startsAt'] as String).toLocal(),
    utcOffsetMinutes: (json['utcOffsetMinutes'] as num?)?.toInt(),
  );
}
