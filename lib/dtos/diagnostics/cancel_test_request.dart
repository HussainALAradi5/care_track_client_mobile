/// POST .../test-orders/{orderId}/cancel body.
class CancelTestRequest {
  const CancelTestRequest({required this.reason});

  final String reason;

  Map<String, dynamic> toJson() => {'reason': reason.trim()};
}
