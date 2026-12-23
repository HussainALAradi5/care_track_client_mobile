import '../../config/endpoints.dart';
import '../../constants/permission_codes.dart';
import '../../dtos/common/page_request.dart';
import '../../dtos/diagnostics/cancel_test_request.dart';
import '../../dtos/diagnostics/order_tests_request.dart';
import '../../dtos/diagnostics/review_result_request.dart';
import '../../models/common/page_result.dart';
import '../../models/diagnostics/test_order.dart';
import '../../models/diagnostics/test_type.dart';
import '../api/api_client.dart';

/// Tests and their results: a visit's for its care team, those a doctor has to review, and the patient's own.
class TestOrderService {
  TestOrderService(this._api);

  final ApiClient _api;

  /// Newest first.
  Future<PageResult<TestOrder>> forSession(String hospitalId, String sessionId, PageRequest request) =>
      _page(Endpoints.sessionTestOrders(hospitalId, sessionId), request);

  /// One order for each test, all or none.
  Future<List<TestOrder>> order(
    String hospitalId,
    String sessionId,
    OrderTestsRequest request, {
    required String requestKey,
  }) async {
    final saved = await _api.postList(
      Endpoints.sessionTestOrders(hospitalId, sessionId),
      body: request.toJson(),
      headers: {PermissionCodes.idempotencyHeader: requestKey},
    );
    return [for (final order in saved) TestOrder.fromJson(order as Map<String, dynamic>)];
  }

  Future<TestOrder> byId(String hospitalId, String orderId) async =>
      TestOrder.fromJson(await _api.get(Endpoints.testOrder(hospitalId, orderId)));

  Future<TestOrder> cancel(String hospitalId, String orderId, CancelTestRequest request) async =>
      TestOrder.fromJson(await _api.post(Endpoints.cancelTestOrder(hospitalId, orderId), body: request.toJson()));

  Future<TestOrder> review(String hospitalId, String orderId, ReviewResultRequest request) async =>
      TestOrder.fromJson(await _api.post(Endpoints.reviewTestResult(hospitalId, orderId), body: request.toJson()));

  /// Results nobody reviewed, for the doctor's own patients: urgent first, then oldest.
  Future<PageResult<TestOrder>> toReview(String hospitalId, PageRequest request) =>
      _page(Endpoints.testsToReview(hospitalId), request);

  /// The tests the hospital offers; the request's filter is `q`.
  Future<PageResult<TestType>> types(String hospitalId, PageRequest request) async =>
      PageResult.fromJson(await _api.get(Endpoints.testTypes(hospitalId), query: request.toQuery()), TestType.fromJson);

  /// The patient's own from every hospital, newest first.
  Future<PageResult<TestOrder>> mine(PageRequest request) => _page(Endpoints.myTestOrders, request);

  Future<TestOrder> mineById(String orderId) async =>
      TestOrder.fromJson(await _api.get(Endpoints.myTestOrder(orderId)));

  Future<PageResult<TestOrder>> _page(String path, PageRequest request) async =>
      PageResult.fromJson(await _api.get(path, query: request.toQuery()), TestOrder.fromJson);
}
