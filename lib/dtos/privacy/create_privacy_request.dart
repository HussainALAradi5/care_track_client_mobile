import '../../enums/privacy/privacy_request_kind.dart';

/// POST /api/privacy/requests body.
class CreatePrivacyRequest {
  const CreatePrivacyRequest({required this.organizationId, required this.kind, required this.details});

  final String organizationId;
  final PrivacyRequestKind kind;
  final String details;

  Map<String, dynamic> toJson() => {'organizationId': organizationId, 'kind': kind.wire, 'details': details.trim()};
}
