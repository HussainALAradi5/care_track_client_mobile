/// Server TakeoverRequestDto: a colleague asked to take over an open visit, until they answer.
class TakeoverRequest {
  const TakeoverRequest({
    required this.id,
    required this.askedDoctorId,
    required this.askedDoctorName,
    required this.askedByName,
    required this.reason,
  });

  final String id;
  final String askedDoctorId;
  final String askedDoctorName;
  final String askedByName;
  final String reason;

  factory TakeoverRequest.fromJson(Map<String, dynamic> json) => TakeoverRequest(
    id: json['id'] as String,
    askedDoctorId: json['askedDoctorId'] as String,
    askedDoctorName: json['askedDoctorName'] as String,
    askedByName: json['askedByName'] as String,
    reason: json['reason'] as String,
  );
}
