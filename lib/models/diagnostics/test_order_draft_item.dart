import '../../dtos/diagnostics/order_test_item_request.dart';
import '../../enums/diagnostics/test_priority.dart';
import 'test_type.dart';

/// One test on the list being written.
class TestOrderDraftItem {
  const TestOrderDraftItem({required this.type, this.priority = TestPriority.routine});

  final TestType type;
  final TestPriority priority;

  OrderTestItemRequest toRequest() => OrderTestItemRequest(testTypeId: type.id, priority: priority);
}
