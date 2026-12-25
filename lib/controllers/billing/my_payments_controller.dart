import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../dtos/common/page_request.dart';
import '../../models/billing/charge.dart';
import '../../models/billing/receipt.dart';
import '../../models/common/page_result.dart';
import '../../models/common/paged_items.dart';
import '../care/hospital_paged_controller.dart';
import '../core/service_providers.dart';
import '../guardians/acting_controller.dart';

/// The patient's receipts from every hospital, newest first, keyed on who is signed in so sign-out empties it.
class MyReceiptsController extends HospitalPagedController<Receipt> {
  @override
  String? watchHospitalId() => ref.watch(carePatientIdProvider);

  @override
  String? readHospitalId() => ref.read(carePatientIdProvider);

  @override
  Future<PageResult<Receipt>> fetch(String hospitalId, PageRequest request) =>
      ref.read(paymentServiceProvider).receipts(request);
}

final myReceiptsProvider = AsyncNotifierProvider.autoDispose<MyReceiptsController, PagedItems<Receipt>>(
  MyReceiptsController.new,
);

/// What the patient still has to pay, at every hospital; empty signed out.
final myOpenChargesProvider = FutureProvider.autoDispose<List<Charge>>((ref) async {
  if (ref.watch(carePatientIdProvider) == null) return const [];
  return (await ref.read(paymentServiceProvider).openCharges(const PageRequest(page: 0, pageSize: 100))).items;
});

/// One of the patient's own receipts; null signed out.
final myReceiptProvider = FutureProvider.autoDispose.family<Receipt?, String>((ref, id) async {
  if (ref.watch(carePatientIdProvider) == null) return null;
  return ref.read(paymentServiceProvider).receipt(id);
});
