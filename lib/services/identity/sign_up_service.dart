import '../../config/endpoints.dart';
import '../../dtos/identity/link_code_request.dart';
import '../../dtos/identity/sign_up_request.dart';
import '../../models/identity/person_names.dart';
import '../../models/identity/session_user.dart';
import '../api/api_client.dart';

class SignUpService {
  SignUpService(this._api);

  final ApiClient _api;

  /// Creates the caller's account as a patient at the chosen Hospital.
  Future<SessionUser> signUp(SignUpRequest request) async =>
      SessionUser.fromJson(await _api.post(Endpoints.signUp, body: request.toJson()));

  /// Opens the record a hospital made, with the code it printed.
  Future<SessionUser> linkCode(LinkCodeRequest request) async =>
      SessionUser.fromJson(await _api.post(Endpoints.linkCode, body: request.toJson()));

  Future<SessionUser> saveName(PersonNames names) async =>
      SessionUser.fromJson(await _api.put(Endpoints.myName, body: names.toJson()));
}
