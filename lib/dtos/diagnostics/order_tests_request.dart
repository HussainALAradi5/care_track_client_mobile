import 'order_test_item_request.dart';

/// POST .../sessions/{sessionId}/test-orders body.
class OrderTestsRequest {
  const OrderTestsRequest({required this.tests, required this.question});

  final List<OrderTestItemRequest> tests;
  final String question;

  Map<String, dynamic> toJson() => {
    'tests': [for (final test in tests) test.toJson()],
    'question': question.trim(),
  };
}
