/// POST .../sessions/{sessionId}/complete body.
class CompleteSessionRequest {
  const CompleteSessionRequest({required this.summary, required this.expectedVersion});

  final String summary;
  final int expectedVersion;

  Map<String, dynamic> toJson() => {'summary': summary.trim(), 'expectedVersion': expectedVersion};
}
