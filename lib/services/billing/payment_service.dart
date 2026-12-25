import '../../config/endpoints.dart';
import '../../dtos/common/page_request.dart';
import '../../models/billing/charge.dart';
import '../../models/billing/receipt.dart';
import '../../models/common/page_result.dart';
import '../api/api_client.dart';

/// The patient's own payments at every hospital; staff take payments on the website.
class PaymentService {
  PaymentService(this._api);

  final ApiClient _api;

  /// What is still to pay.
  Future<PageResult<Charge>> openCharges(PageRequest request) async =>
      PageResult.fromJson(await _api.get(Endpoints.myCharges, query: request.toQuery()), Charge.fromJson);

  /// Newest first.
  Future<PageResult<Receipt>> receipts(PageRequest request) async =>
      PageResult.fromJson(await _api.get(Endpoints.myReceipts, query: request.toQuery()), Receipt.fromJson);

  Future<Receipt> receipt(String receiptId) async => Receipt.fromJson(await _api.get(Endpoints.myReceipt(receiptId)));
}
