import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../dtos/common/page_request.dart';
import '../../models/common/page_result.dart';
import '../../models/common/paged_items.dart';
import '../../models/diagnostics/test_order.dart';
import '../guardians/acting_controller.dart';
import '../care/hospital_paged_controller.dart';
import '../core/service_providers.dart';

/// The patient's tests from every hospital, newest first, keyed on who is signed in so sign-out empties it.
class MyTestsController extends HospitalPagedController<TestOrder> {
  @override
  String? watchHospitalId() => ref.watch(carePatientIdProvider);

  @override
  String? readHospitalId() => ref.read(carePatientIdProvider);

  @override
  Future<PageResult<TestOrder>> fetch(String hospitalId, PageRequest request) =>
      ref.read(testOrderServiceProvider).mine(request);
}

final myTestsProvider = AsyncNotifierProvider.autoDispose<MyTestsController, PagedItems<TestOrder>>(
  MyTestsController.new,
);

/// One of the patient's own tests; null signed out.
final myTestProvider = FutureProvider.autoDispose.family<TestOrder?, String>((ref, id) async {
  if (ref.watch(carePatientIdProvider) == null) return null;
  return ref.read(testOrderServiceProvider).mineById(id);
});
