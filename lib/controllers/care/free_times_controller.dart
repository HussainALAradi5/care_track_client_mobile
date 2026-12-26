import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/care/free_times.dart';
import '../core/service_providers.dart';
import '../guardians/acting_controller.dart';
import 'patient_context_controller.dart';

/// The doctor, and the visit being moved, whose own time then counts as free.
typedef FreeTimesOf = ({String doctorId, String? movedId});

/// When a doctor of the selected hospital can be booked; null without a hospital.
final freeTimesProvider = FutureProvider.autoDispose.family<FreeTimes?, FreeTimesOf>((ref, of) async {
  ref.watch(carePatientIdProvider);
  final hospitalId = ref.watch(selectedHospitalProvider.select((h) => h?.id));
  if (hospitalId == null) return null;
  return ref.read(bookingServiceProvider).freeTimes(hospitalId, of.doctorId, movedId: of.movedId);
});
