import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../dtos/common/page_request.dart';
import '../../models/common/page_result.dart';
import '../../models/common/paged_items.dart';
import '../../models/pharmacy/prescription.dart';
import '../guardians/acting_controller.dart';
import '../care/hospital_paged_controller.dart';
import '../core/service_providers.dart';

/// The patient's prescriptions from every hospital, newest first, keyed on who is signed in so sign-out empties it.
class MyPrescriptionsController extends HospitalPagedController<Prescription> {
  @override
  String? watchHospitalId() => ref.watch(carePatientIdProvider);

  @override
  String? readHospitalId() => ref.read(carePatientIdProvider);

  @override
  Future<PageResult<Prescription>> fetch(String hospitalId, PageRequest request) =>
      ref.read(prescriptionServiceProvider).mine(request);
}

final myPrescriptionsProvider = AsyncNotifierProvider.autoDispose<MyPrescriptionsController, PagedItems<Prescription>>(
  MyPrescriptionsController.new,
);

/// One of the patient's own prescriptions; null signed out.
final myPrescriptionProvider = FutureProvider.autoDispose.family<Prescription?, String>((ref, id) async {
  if (ref.watch(carePatientIdProvider) == null) return null;
  return ref.read(prescriptionServiceProvider).mineById(id);
});
