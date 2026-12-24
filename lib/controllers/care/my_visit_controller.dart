import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/care/clinical_session.dart';
import '../guardians/acting_controller.dart';
import '../core/service_providers.dart';
import 'patient_context_controller.dart';
import '../ui/language_controller.dart';

/// The patient's own visit at the selected Hospital, by its appointment; null when it has not started.
final myVisitProvider = FutureProvider.autoDispose.family<ClinicalSession?, String>((ref, appointmentId) async {
  ref.watch(languageProvider);
  final hospitalId = ref.watch(selectedHospitalProvider.select((h) => h?.id));
  if (ref.watch(carePatientIdProvider) == null || hospitalId == null) return null;
  return ref.read(visitServiceProvider).ofAppointment(hospitalId, appointmentId);
});
