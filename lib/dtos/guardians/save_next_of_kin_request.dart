/// PUT /api/patients/me/next-of-kin body.
class SaveNextOfKinRequest {
  const SaveNextOfKinRequest({
    required this.name,
    required this.relationship,
    required this.phoneNumber,
    required this.expectedVersion,
  });

  final String name;
  final String relationship;
  final String phoneNumber;
  final int? expectedVersion;

  Map<String, dynamic> toJson() => {
    'name': name,
    'relationship': relationship,
    'phoneNumber': phoneNumber,
    'expectedVersion': expectedVersion,
  };
}
