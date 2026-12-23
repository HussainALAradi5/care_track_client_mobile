import '../../enums/diagnostics/test_priority.dart';

/// One test of an order.
class OrderTestItemRequest {
  const OrderTestItemRequest({required this.testTypeId, required this.priority});

  final String testTypeId;
  final TestPriority priority;

  Map<String, dynamic> toJson() => {'testTypeId': testTypeId, 'priority': priority.wire};
}
