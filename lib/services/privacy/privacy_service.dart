import 'dart:typed_data';

import '../../config/endpoints.dart';
import '../../dtos/common/page_request.dart';
import '../../dtos/privacy/create_privacy_request.dart';
import '../../models/common/page_result.dart';
import '../../models/privacy/privacy_notice.dart';
import '../../models/privacy/privacy_request.dart';
import '../api/api_client.dart';

/// The signed-in person's rights over their own data.
class PrivacyService {
  PrivacyService(this._api);

  final ApiClient _api;

  Future<List<PrivacyNotice>> notices() => _notices(Endpoints.privacyNotices);

  /// Those the person was not shown yet.
  Future<List<PrivacyNotice>> dueNotices() => _notices(Endpoints.privacyNoticesDue);

  Future<void> markRead(PrivacyNotice notice) =>
      _api.postNoContent(Endpoints.privacyNoticeRead(notice.organizationId), body: {'version': notice.version});

  /// Everything this hospital holds about the person, as a ZIP; refused when the sign-in is not fresh.
  Future<Uint8List> copy(String hospitalId) => _api.getBytes(Endpoints.privacyCopy(hospitalId));

  Future<PageResult<PrivacyRequest>> mine(PageRequest request) async => PageResult.fromJson(
    await _api.get(Endpoints.myPrivacyRequests, query: request.toQuery()),
    PrivacyRequest.fromJson,
  );

  Future<void> ask(CreatePrivacyRequest request) => _api.post(Endpoints.privacyRequests, body: request.toJson());

  Future<void> withdraw(PrivacyRequest request) =>
      _api.post(Endpoints.withdrawPrivacyRequest(request.id), body: {'expectedVersion': request.version});

  Future<List<PrivacyNotice>> _notices(String path) async => [
    for (final notice in await _api.getList(path)) PrivacyNotice.fromJson(notice as Map<String, dynamic>),
  ];
}
