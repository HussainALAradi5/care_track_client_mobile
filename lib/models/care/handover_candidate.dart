/// Server HandoverCandidateDto: a doctor in the visit's room now, who can take the visit over.
class HandoverCandidate {
  const HandoverCandidate({required this.clinicianId, required this.name});

  final String clinicianId;
  final String name;

  factory HandoverCandidate.fromJson(Map<String, dynamic> json) =>
      HandoverCandidate(clinicianId: json['clinicianId'] as String, name: json['name'] as String);
}
