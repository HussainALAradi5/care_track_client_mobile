import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/error_codes.dart';
import '../../constants/texts/common_texts.dart';
import '../../constants/texts/visit_texts.dart';
import '../../dtos/care/complete_session_request.dart';
import '../../dtos/care/handover_session_request.dart';
import '../../dtos/care/record_treatment_request.dart';
import '../../dtos/care/start_session_request.dart';
import '../../models/care/appointment.dart';
import '../../models/care/clinical_session.dart';
import '../../models/care/visit.dart';
import '../../models/common/user_facing_error.dart';
import '../../utilities/http/error_message.dart';
import '../../utilities/http/refused_change.dart';
import '../core/service_providers.dart';
import '../workforce/my_rooms_controller.dart';
import 'my_visits_controller.dart';
import 'visit_hospital_provider.dart';
import 'visit_summary_draft_controller.dart';
import 'visit_treatments_controller.dart';
import '../ui/language_controller.dart';

/// One visit of the clinician's, by its appointment; null while no Hospital is selected. A refused change reloads the
/// visit, so the next try carries the latest version.
class VisitController extends AsyncNotifier<Visit?> {
  VisitController(this.appointmentId);

  final String appointmentId;

  @override
  Future<Visit?> build() async {
    // Names come in the language of the app.
    ref.watch(languageProvider);
    final hospitalId = ref.watch(visitHospitalIdProvider);
    if (hospitalId == null) return null;
    final appointment = _appointment(hospitalId);
    final session = ref.read(visitServiceProvider).ofAppointment(hospitalId, appointmentId);
    await Future.wait<Object?>([appointment, session]);
    final (a, s) = (await appointment, await session);
    if (a == null && s == null) throw UserFacingError(CommonTexts.forbidden);
    return Visit(appointment: a, session: s);
  }

  /// Null when it is another clinician's: the rest of the care team reads the visit by its session.
  Future<Appointment?> _appointment(String hospitalId) async {
    try {
      return await ref.read(appointmentServiceProvider).byId(hospitalId, appointmentId);
    } catch (error) {
      if (isForbidden(error)) return null;
      rethrow;
    }
  }

  /// Loads the visit again; a failed load keeps what is shown.
  Future<void> reload() async {
    if (!ref.mounted) return;
    ref.invalidateSelf();
    await future.then<void>((_) {}, onError: (_) {});
  }

  Future<void> start(String roomId) => _change((hospitalId, visit) async {
    final appointment = visit.appointment!;
    final request = StartSessionRequest(roomId: roomId, expectedAppointmentVersion: appointment.version);
    try {
      return await ref.read(visitServiceProvider).start(hospitalId, appointment.id, request);
    } catch (error) {
      // Elsewhere this code is about cancelling; here it can only mean the patient is not checked in.
      if (apiErrorCodeOf(error) != ErrorCodes.appointmentStateInvalid) rethrow;
      throw UserFacingError(VisitTexts.patientNotArrived);
    }
  });

  Future<void> handOver(String clinicianId, String reason) => _change((hospitalId, visit) {
    final session = visit.session!;
    final request = HandoverSessionRequest(
      incomingClinicianId: clinicianId,
      reason: reason,
      expectedVersion: session.version,
    );
    return ref.read(visitServiceProvider).handover(hospitalId, session.id, request);
  });

  /// The doctor asked becomes responsible and has the room from now.
  Future<void> takeOver(String requestId) async {
    await _change((hospitalId, _) => ref.read(takeoverServiceProvider).accept(hospitalId, requestId));
    if (ref.mounted) ref.invalidate(myRoomsProvider);
  }

  Future<void> finish(String summary) async {
    final draft = ref.read(visitSummaryDraftProvider(appointmentId).notifier);
    await _change((hospitalId, visit) {
      final session = visit.session!;
      final request = CompleteSessionRequest(summary: summary, expectedVersion: session.version);
      return ref.read(visitServiceProvider).complete(hospitalId, session.id, request);
    });
    draft.clear();
  }

  /// [requestKey] is the same for every try of one form, so a treatment whose answer was lost is not recorded twice.
  Future<void> addTreatment(
    String typeId, {
    required String description,
    required String outcome,
    required String requestKey,
  }) async {
    final hospitalId = ref.read(visitHospitalIdProvider);
    final session = state.value?.session;
    if (hospitalId == null || session == null) return;
    final request = RecordTreatmentRequest(
      treatmentTypeId: typeId,
      description: description,
      outcome: outcome,
      expectedSessionVersion: session.version,
    );
    final added = await reloadingWhenRefused(
      () async {
        try {
          return await ref
              .read(visitServiceProvider)
              .recordTreatment(hospitalId, session.id, request, requestKey: requestKey);
        } catch (error) {
          if (apiErrorCodeOf(error) != ErrorCodes.idempotencyConflict) rethrow;
          throw UserFacingError(VisitTexts.treatmentAlreadySaved);
        }
      },
      () async {
        if (ref.mounted) ref.invalidate(visitTreatmentsProvider(session.id));
        await reload();
      },
    );
    if (_isStillAt(hospitalId)) ref.read(visitTreatmentsProvider(session.id).notifier).append(added);
  }

  Future<void> _change(Future<ClinicalSession> Function(String hospitalId, Visit visit) call) async {
    final hospitalId = ref.read(visitHospitalIdProvider);
    final visit = state.value;
    if (hospitalId == null || visit == null) return;
    final session = await reloadingWhenRefused(() => call(hospitalId, visit), reload);
    if (!_isStillAt(hospitalId)) return;
    state = AsyncData(visit.withSession(session));
    ref.invalidate(myVisitsProvider);
  }

  /// An answer that arrives after leaving, signing out or changing Hospital is dropped.
  bool _isStillAt(String hospitalId) => ref.mounted && ref.read(visitHospitalIdProvider) == hospitalId;
}

final visitProvider = AsyncNotifierProvider.autoDispose.family<VisitController, Visit?, String>(VisitController.new);
