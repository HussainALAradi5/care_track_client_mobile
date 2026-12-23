import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/pharmacy/prescription_check.dart';
import '../../utilities/http/settled_value.dart';
import '../care/medicine_allergy_controller.dart';
import '../care/patient_allergies_controller.dart';
import '../care/visit_controller.dart';
import 'prescription_draft_controller.dart';

/// The allergies and every chosen medicine's result, for the prescription being written after one visit.
final prescriptionCheckProvider = Provider.autoDispose.family<PrescriptionCheck, String>((ref, appointmentId) {
  final session = ref.watch(visitProvider(appointmentId)).value?.session;
  if (session == null) return const PrescriptionCheck(overview: null, results: {}, hasFailed: false);
  final draft = ref.watch(prescriptionDraftProvider(appointmentId));
  final overview = ref.watch(patientAllergiesProvider(session.patientId));
  final answers = {
    for (final item in draft.items)
      if (item.medicine case final medicine?)
        medicine.id: ref.watch(medicineAllergyProvider((sessionId: session.id, medicineId: medicine.id))),
  };
  return PrescriptionCheck(
    overview: settledValue(overview),
    results: {for (final MapEntry(key: id, :value) in answers.entries) id: ?settledValue(value)},
    hasFailed: hasFailed(overview) || answers.values.any(hasFailed),
    failedMedicines: {
      for (final MapEntry(key: id, :value) in answers.entries)
        if (hasFailed(overview) || hasFailed(value)) id,
    },
  );
});
