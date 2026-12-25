import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/care/appointment.dart';
import '../core/service_providers.dart';
import '../guardians/acting_controller.dart';
import 'patient_context_controller.dart';

/// One appointment of the patient at the selected hospital, as the server has it now; null without a hospital.
final myAppointmentProvider = FutureProvider.autoDispose.family<Appointment?, String>((ref, appointmentId) async {
  ref.watch(carePatientIdProvider);
  final hospitalId = ref.watch(selectedHospitalProvider.select((h) => h?.id));
  return hospitalId == null ? null : ref.read(appointmentServiceProvider).byId(hospitalId, appointmentId);
});
