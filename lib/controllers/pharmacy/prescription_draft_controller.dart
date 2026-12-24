import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/error_codes.dart';
import '../../constants/texts/common_texts.dart';
import '../../constants/texts/prescription_texts.dart';
import '../../dtos/pharmacy/create_prescription_request.dart';
import '../../models/common/user_facing_error.dart';
import '../../models/pharmacy/prescription.dart';
import '../../models/pharmacy/prescription_draft.dart';
import '../../models/pharmacy/prescription_draft_item.dart';
import '../../models/ui/search_option.dart';
import '../../utilities/chat/client_key.dart';
import '../../utilities/http/error_message.dart';
import '../../utilities/http/refused_change.dart';
import '../auth/auth_controller.dart';
import '../care/patient_allergies_controller.dart';
import '../care/visit_controller.dart';
import '../care/visit_hospital_provider.dart';
import '../core/service_providers.dart';
import 'visit_prescriptions_controller.dart';

/// The prescription typed but not sent yet, by appointment. It is clinical text, so it lives in memory only: with its
/// key it survives every refusal and closing the form, and goes once saved, at sign-out or when the app closes.
class PrescriptionDraftController extends Notifier<PrescriptionDraft> {
  PrescriptionDraftController(this.appointmentId);

  final String appointmentId;
  var _nextItem = 0;

  @override
  PrescriptionDraft build() {
    // The container's own subscription hears a sign-out even while no form is open to read this draft.
    final signIn = ref.container.listen(signedInUserIdProvider, (_, _) => clear());
    ref.onDispose(signIn.close);
    return _empty();
  }

  PrescriptionDraft _empty() => PrescriptionDraft(requestKey: generateClientKey(), items: [_blankItem()]);
  PrescriptionDraftItem _blankItem() => PrescriptionDraftItem(key: _nextItem++);

  void clear() => state = _empty();

  void addItem() {
    if (state.canAdd) state = state.copyWith(items: [...state.items, _blankItem()]);
  }

  void removeItem(int key) {
    if (state.canRemove) state = state.copyWith(items: [...state.items.where((item) => item.key != key)]);
  }

  void changeItem(int key, PrescriptionDraftItem Function(PrescriptionDraftItem item) change) =>
      state = state.copyWith(items: [for (final item in state.items) item.key == key ? change(item) : item]);

  /// False, changing nothing, when another card already has this medicine. Another medicine starts without a reason.
  bool chooseMedicine(int key, SearchOption medicine) {
    if (state.items.any((item) => item.key != key && item.medicine?.id == medicine.id)) return false;
    changeItem(
      key,
      (item) => item.copyWith(medicine: medicine, allergyReason: item.medicine?.id == medicine.id ? null : ''),
    );
    return true;
  }

  /// Leaving the form keeps the draft, unless its key can never be used again.
  void leaveForm() {
    if (state.keySpent) clear();
  }

  /// Sends the list the doctor confirmed. Every try carries the draft's one key, so a prescription whose answer was
  /// lost is not saved twice. A refusal loads the visit and the allergies again, so the next try has the latest.
  Future<void> send(PrescriptionDraft confirmed) async {
    final hospitalId = ref.read(visitHospitalIdProvider);
    final session = ref.read(visitProvider(appointmentId)).value?.session;
    if (hospitalId == null || session == null) throw const UserFacingError(CommonTexts.genericError);
    final request = CreatePrescriptionRequest(
      expectedSessionVersion: session.version,
      items: [for (final item in confirmed.items) item.toRequest()],
    );
    final issued = await reloadingWhenRefused(
      () => _issue(hospitalId, session.id, request, confirmed.requestKey),
      () async {
        if (!ref.mounted) return;
        ref.invalidate(visitPrescriptionsProvider(session.id));
        await Future.wait([
          ref.read(visitProvider(appointmentId).notifier).reload(),
          ref.read(patientAllergiesProvider(session.patientId).notifier).reload(),
        ]);
      },
    );
    if (!ref.mounted) return;
    clear();
    if (ref.read(visitHospitalIdProvider) == hospitalId) {
      ref.read(visitPrescriptionsProvider(session.id).notifier).prepend(issued);
    }
  }

  Future<Prescription> _issue(
    String hospitalId,
    String sessionId,
    CreatePrescriptionRequest request,
    String key,
  ) async {
    try {
      return await ref.read(prescriptionServiceProvider).issue(hospitalId, sessionId, request, requestKey: key);
    } catch (error) {
      if (apiErrorCodeOf(error) == ErrorCodes.birthDateRequired) {
        throw const UserFacingError(PrescriptionTexts.birthDateNeeded);
      }
      // Elsewhere this code is about a booking request someone else decided.
      if (apiErrorCodeOf(error) != ErrorCodes.idempotencyConflict) rethrow;
      if (ref.mounted && state.requestKey == key) state = state.copyWith(keySpent: true);
      throw const UserFacingError(PrescriptionTexts.alreadySaved);
    }
  }
}

final prescriptionDraftProvider = NotifierProvider.family<PrescriptionDraftController, PrescriptionDraft, String>(
  PrescriptionDraftController.new,
);
