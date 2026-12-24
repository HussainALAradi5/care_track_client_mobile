import '../../enums/guardians/guardian_relationship.dart';

/// A guardian the hospital confirmed, for the staff who care for the child.
class GuardianContact {
  const GuardianContact({required this.name, required this.relationship, required this.phoneNumber});

  final String name;
  final GuardianRelationship relationship;
  final String? phoneNumber;

  factory GuardianContact.fromJson(Map<String, dynamic> json) => GuardianContact(
    name: json['name'] as String,
    relationship: GuardianRelationship.fromWire(json['relationship'] as String),
    phoneNumber: json['phoneNumber'] as String?,
  );
}
