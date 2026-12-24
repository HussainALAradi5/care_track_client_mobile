import '../../config/endpoints.dart';
import '../../dtos/guardians/ask_guardianship_request.dart';
import '../../dtos/guardians/save_next_of_kin_request.dart';
import '../../models/guardians/my_child.dart';
import '../../models/guardians/next_of_kin.dart';
import '../../models/identity/session_user.dart';
import '../../utilities/time/dates.dart';
import '../api/api_client.dart';

/// The person's children, next of kin and birth date.
class FamilyService {
  FamilyService(this._api);

  final ApiClient _api;

  Future<List<MyChild>> children() async => [
    for (final child in await _api.getList(Endpoints.myChildren)) MyChild.fromJson(child as Map<String, dynamic>),
  ];

  Future<MyChild> ask(AskGuardianshipRequest request) async =>
      MyChild.fromJson(await _api.post(Endpoints.myChildren, body: request.toJson()));

  Future<void> stop(String guardianshipId) => _api.postNoContent(Endpoints.stopGuardianship(guardianshipId));

  /// Of the person the pages are for.
  Future<NextOfKin> nextOfKin() async => NextOfKin.fromJson(await _api.get(Endpoints.myNextOfKin));

  Future<NextOfKin> saveNextOfKin(SaveNextOfKinRequest request) async =>
      NextOfKin.fromJson(await _api.put(Endpoints.myNextOfKin, body: request.toJson()));

  /// Once, for an account that has none.
  Future<SessionUser> saveBirthDate(DateTime birthDate) async =>
      SessionUser.fromJson(await _api.put(Endpoints.myBirthDate, body: {'birthDate': isoDay(birthDate)}));
}
