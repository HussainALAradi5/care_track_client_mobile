import '../../utilities/time/dates.dart';

/// POST /api/auth/link-code body (LinkCodeRequest).
class LinkCodeRequest {
  const LinkCodeRequest({required this.code, required this.birthDate});

  final String code;
  final DateTime birthDate;

  Map<String, dynamic> toJson() => {'code': code.trim(), 'birthDate': isoDay(birthDate)};
}
