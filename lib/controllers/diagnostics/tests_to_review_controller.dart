import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/permission_codes.dart';
import '../../dtos/common/page_request.dart';
import '../../models/common/page_result.dart';
import '../../models/common/paged_items.dart';
import '../../models/diagnostics/test_order.dart';
import '../care/staff_paged_controller.dart';
import '../core/service_providers.dart';

/// Results no doctor has reviewed, for the doctor's own patients: urgent first, then oldest.
class TestsToReviewController extends StaffPagedController<TestOrder> {
  @override
  String get permission => PermissionCodes.testOrder;

  @override
  Future<PageResult<TestOrder>> fetch(String hospitalId, PageRequest request) =>
      ref.read(testOrderServiceProvider).toReview(hospitalId, request);
}

final testsToReviewProvider = AsyncNotifierProvider.autoDispose<TestsToReviewController, PagedItems<TestOrder>>(
  TestsToReviewController.new,
);
