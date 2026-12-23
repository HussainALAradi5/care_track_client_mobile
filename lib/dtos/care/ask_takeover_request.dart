/// POST .../sessions/{sessionId}/takeover-requests body.
class AskTakeoverRequest {
  const AskTakeoverRequest({required this.doctorId, required this.reason, required this.expectedVersion});

  final String doctorId;
  final String reason;
  final int expectedVersion;

  Map<String, dynamic> toJson() => {'doctorId': doctorId, 'reason': reason.trim(), 'expectedVersion': expectedVersion};
}
