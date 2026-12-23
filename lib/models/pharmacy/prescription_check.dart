import '../care/allergy_overview.dart';
import '../care/medicine_allergy.dart';
import 'prescription_draft.dart';
import 'prescription_draft_item.dart';

/// What is known now about the patient's allergies and the medicines of a prescription being written. Whatever is
/// still loading or could not be loaded is missing here, so it can never pass for "no allergies".
class PrescriptionCheck {
  const PrescriptionCheck({
    required this.overview,
    required this.results,
    required this.hasFailed,
    this.failedMedicines = const {},
  });

  /// Null while it is not known.
  final AllergyOverview? overview;

  /// By medicine id.
  final Map<String, MedicineAllergy> results;

  /// Something here could not be loaded.
  final bool hasFailed;

  /// The medicines that could not be compared.
  final Set<String> failedMedicines;

  /// What may be said about a medicine now. While the allergies are not known only a match may be: anything else could
  /// read as harmless.
  MedicineAllergy? shown(String medicineId) {
    final found = results[medicineId];
    return overview != null || (found?.isMatch ?? false) ? found : null;
  }

  bool covers(PrescriptionDraft draft) =>
      overview != null && draft.items.every((item) => item.medicine == null || results.containsKey(item.medicine!.id));

  bool isMatch(PrescriptionDraftItem item) => results[item.medicine?.id]?.isMatch ?? false;

  /// A reason covers only the allergies that were shown with it, so one recorded meanwhile needs another look.
  bool hasOutdatedReason(PrescriptionDraftItem item) =>
      isMatch(item) &&
      item.allergyReason.trim().isNotEmpty &&
      !results[item.medicine!.id]!.allergies.every((allergy) => item.allergyIds.contains(allergy.id));

  bool lacksReason(PrescriptionDraft draft) =>
      draft.items.any((item) => isMatch(item) && (item.allergyReason.trim().isEmpty || hasOutdatedReason(item)));

  bool allows(PrescriptionDraft draft) => covers(draft) && !lacksReason(draft);
}
