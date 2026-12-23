import '../../config/endpoints.dart';
import '../../constants/error_codes.dart';
import '../../dtos/care/ask_takeover_request.dart';
import '../../models/care/clinical_session.dart';
import '../../models/care/handover_candidate.dart';
import '../../models/care/takeover_request.dart';
import '../../utilities/http/error_message.dart';
import '../api/api_client.dart';

/// Asking a colleague to take over an open visit, and their answer.
class TakeoverService {
  TakeoverService(this._api);

  final ApiClient _api;

  /// Doctors of the care team who are at work and free.
  Future<List<HandoverCandidate>> candidates(String hospitalId, String sessionId) async => [
    for (final item in await _api.getList(Endpoints.takeoverCandidates(hospitalId, sessionId)))
      HandoverCandidate.fromJson(item as Map<String, dynamic>, inRoom: false),
  ];

  /// The request that waits for an answer, or null when there is none for this person to see.
  Future<TakeoverRequest?> waiting(String hospitalId, String sessionId) async {
    try {
      return TakeoverRequest.fromJson(await _api.get(Endpoints.takeoverRequest(hospitalId, sessionId)));
    } catch (error) {
      if (apiErrorCodeOf(error) == ErrorCodes.takeoverNotFound) return null;
      rethrow;
    }
  }

  Future<TakeoverRequest> ask(String hospitalId, String sessionId, AskTakeoverRequest request) async =>
      TakeoverRequest.fromJson(await _api.post(Endpoints.askTakeover(hospitalId, sessionId), body: request.toJson()));

  Future<ClinicalSession> accept(String hospitalId, String requestId) async =>
      ClinicalSession.fromJson(await _api.post(Endpoints.acceptTakeover(hospitalId, requestId)));

  Future<void> decline(String hospitalId, String requestId) =>
      _api.post(Endpoints.declineTakeover(hospitalId, requestId));

  Future<void> withdraw(String hospitalId, String requestId) =>
      _api.post(Endpoints.withdrawTakeover(hospitalId, requestId));
}
