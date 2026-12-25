import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_constants.dart';
import '../../dtos/common/page_request.dart';
import '../../models/care/bookable_doctor.dart';
import '../../models/care/booking_options.dart';
import '../../models/common/page_result.dart';
import '../core/service_providers.dart';
import '../guardians/acting_controller.dart';
import 'patient_context_controller.dart';

/// The price, the coming days and the open times at the selected hospital; null without a hospital.
final bookingOptionsProvider = FutureProvider.autoDispose<BookingOptions?>((ref) async {
  ref.watch(carePatientIdProvider);
  final hospitalId = ref.watch(selectedHospitalProvider.select((h) => h?.id));
  return hospitalId == null ? null : ref.read(bookingServiceProvider).options(hospitalId);
});

/// The first page of the selected hospital's doctors whose name matches the search.
final bookableDoctorsProvider = FutureProvider.autoDispose.family<PageResult<BookableDoctor>?, String>((
  ref,
  search,
) async {
  ref.watch(carePatientIdProvider);
  final hospitalId = ref.watch(selectedHospitalProvider.select((h) => h?.id));
  if (hospitalId == null) return null;
  const first = PageRequest(page: 0, pageSize: AppConstants.pageSize);
  return ref.read(bookingServiceProvider).doctors(hospitalId, first, search);
});
