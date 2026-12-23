import '../../config/endpoints.dart';
import '../../constants/error_codes.dart';
import '../../constants/permission_codes.dart';
import '../../dtos/care/complete_session_request.dart';
import '../../dtos/care/handover_session_request.dart';
import '../../dtos/care/record_treatment_request.dart';
import '../../dtos/care/start_session_request.dart';
import '../../dtos/common/page_request.dart';
import '../../models/care/clinical_session.dart';
import '../../models/care/handover_candidate.dart';
import '../../models/care/session_treatment.dart';
import '../../models/care/treatment_type.dart';
import '../../models/common/page_result.dart';
import '../../utilities/http/error_message.dart';
import '../api/api_client.dart';

/// One visit at a Hospital: its session, the treatments done in it, and who can take it over.
class VisitService {
  VisitService(this._api);

  final ApiClient _api;

  /// The visit of an appointment, or null when it has not started.
  Future<ClinicalSession?> ofAppointment(String hospitalId, String appointmentId) async {
    try {
      return ClinicalSession.fromJson(await _api.get(Endpoints.appointmentSession(hospitalId, appointmentId)));
    } catch (error) {
      if (apiErrorCodeOf(error) == ErrorCodes.sessionNotFound) return null;
      rethrow;
    }
  }

  Future<ClinicalSession> start(String hospitalId, String appointmentId, StartSessionRequest request) async =>
      ClinicalSession.fromJson(
        await _api.post(Endpoints.appointmentSession(hospitalId, appointmentId), body: request.toJson()),
      );

  Future<ClinicalSession> complete(String hospitalId, String sessionId, CompleteSessionRequest request) async =>
      ClinicalSession.fromJson(
        await _api.post(Endpoints.completeSession(hospitalId, sessionId), body: request.toJson()),
      );

  Future<ClinicalSession> handover(String hospitalId, String sessionId, HandoverSessionRequest request) async =>
      ClinicalSession.fromJson(
        await _api.post(Endpoints.handoverSession(hospitalId, sessionId), body: request.toJson()),
      );

  Future<List<HandoverCandidate>> handoverCandidates(String hospitalId, String sessionId) async => [
    for (final item in await _api.getList(Endpoints.handoverCandidates(hospitalId, sessionId)))
      HandoverCandidate.fromJson(item as Map<String, dynamic>, inRoom: true),
  ];

  /// Oldest first.
  Future<PageResult<SessionTreatment>> treatments(String hospitalId, String sessionId, PageRequest request) async =>
      PageResult.fromJson(
        await _api.get(Endpoints.sessionTreatments(hospitalId, sessionId), query: request.toQuery()),
        SessionTreatment.fromJson,
      );

  Future<SessionTreatment> recordTreatment(
    String hospitalId,
    String sessionId,
    RecordTreatmentRequest request, {
    required String requestKey,
  }) async => SessionTreatment.fromJson(
    await _api.post(
      Endpoints.sessionTreatments(hospitalId, sessionId),
      body: request.toJson(),
      headers: {PermissionCodes.idempotencyHeader: requestKey},
    ),
  );

  /// The hospital's treatments; the request's filters are `q` (name or code) and `status`.
  Future<PageResult<TreatmentType>> treatmentTypes(String hospitalId, PageRequest request) async => PageResult.fromJson(
    await _api.get(Endpoints.treatmentTypes(hospitalId), query: request.toQuery()),
    TreatmentType.fromJson,
  );
}
