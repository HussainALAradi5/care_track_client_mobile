/// POST .../sessions/{sessionId}/handover body.
class HandoverSessionRequest {
  const HandoverSessionRequest({
    required this.incomingClinicianId,
    required this.reason,
    required this.expectedVersion,
  });

  final String incomingClinicianId;
  final String reason;
  final int expectedVersion;

  Map<String, dynamic> toJson() => {
    'incomingClinicianId': incomingClinicianId,
    'reason': reason.trim(),
    'expectedVersion': expectedVersion,
  };
}
