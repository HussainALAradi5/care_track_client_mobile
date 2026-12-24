import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/guardians/patient_contacts.dart';
import '../care/visit_hospital_provider.dart';
import '../core/service_providers.dart';

/// Whom to call about the patient of a visit; null while no Hospital is selected.
final patientContactsProvider = FutureProvider.autoDispose.family<PatientContacts?, String>((ref, patientId) async {
  final hospitalId = ref.watch(visitHospitalIdProvider);
  return hospitalId == null ? null : ref.read(guardianshipServiceProvider).contacts(hospitalId, patientId);
});
