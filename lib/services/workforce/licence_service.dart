import '../../config/endpoints.dart';
import '../../models/workforce/licence.dart';
import '../api/api_client.dart';

/// Professional licences. The app only reads a person's own; HR works with them on the website.
class LicenceService {
  LicenceService(this._api);

  final ApiClient _api;

  Future<Licence> of(String organizationId, String userId) async =>
      Licence.fromJson(await _api.get(Endpoints.licence(organizationId, userId)));
}
