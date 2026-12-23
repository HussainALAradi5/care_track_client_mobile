/// Server HandoverCandidateDto: a doctor who can get the visit now, or once they accept.
class HandoverCandidate {
  const HandoverCandidate({required this.clinicianId, required this.name, required this.inRoom});

  final String clinicianId;
  final String name;

  /// Already checked in to the visit's room, so they get it at once; the others are at work and free, and are asked.
  final bool inRoom;

  factory HandoverCandidate.fromJson(Map<String, dynamic> json, {required bool inRoom}) =>
      HandoverCandidate(clinicianId: json['clinicianId'] as String, name: json['name'] as String, inRoom: inRoom);
}
