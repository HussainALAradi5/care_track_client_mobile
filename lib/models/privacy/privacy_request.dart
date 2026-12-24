import '../../enums/privacy/privacy_request_kind.dart';
import '../../enums/privacy/privacy_request_outcome.dart';
import '../../enums/privacy/privacy_request_status.dart';

/// Server PrivacyRequestDto as this person sees their own request.
class PrivacyRequest {
  const PrivacyRequest({
    required this.id,
    required this.organizationName,
    required this.kind,
    required this.details,
    required this.status,
    required this.requestedAt,
    required this.dueAt,
    required this.outcome,
    required this.answer,
    required this.answeredByName,
    required this.version,
    required this.canWithdraw,
  });

  final String id;
  final String organizationName;
  final PrivacyRequestKind kind;
  final String details;
  final PrivacyRequestStatus status;
  final DateTime requestedAt;
  final DateTime dueAt;
  final PrivacyRequestOutcome? outcome;
  final String? answer;
  final String? answeredByName;
  final int version;
  final bool canWithdraw;

  factory PrivacyRequest.fromJson(Map<String, dynamic> json) => PrivacyRequest(
    id: json['id'] as String,
    organizationName: json['organizationName'] as String,
    kind: PrivacyRequestKind.fromWire(json['kind'] as String),
    details: json['details'] as String,
    status: PrivacyRequestStatus.fromWire(json['status'] as String),
    requestedAt: DateTime.parse(json['requestedAt'] as String),
    dueAt: DateTime.parse(json['dueAt'] as String),
    outcome: json['outcome'] == null ? null : PrivacyRequestOutcome.fromWire(json['outcome'] as String),
    answer: json['answer'] as String?,
    answeredByName: json['answeredByName'] as String?,
    version: (json['version'] as num).toInt(),
    canWithdraw: json['canWithdraw'] as bool,
  );
}
