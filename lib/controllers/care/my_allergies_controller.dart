import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/care/allergy_overview.dart';
import '../guardians/acting_controller.dart';
import '../core/service_providers.dart';
import 'patient_context_controller.dart';

/// The patient's own active allergies at the selected Hospital; null signed out or without a Hospital.
final myAllergiesProvider = FutureProvider.autoDispose<AllergyOverview?>((ref) async {
  final hospitalId = ref.watch(selectedHospitalProvider.select((h) => h?.id));
  final userId = ref.watch(carePatientIdProvider);
  if (userId == null || hospitalId == null) return null;
  return ref.read(allergyServiceProvider).overview(hospitalId, userId);
});
