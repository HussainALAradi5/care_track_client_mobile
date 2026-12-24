import '../../enums/guardians/guardian_relationship.dart';
import '../../enums/identity/gender.dart';
import '../../utilities/time/dates.dart';

/// POST /api/guardians/me/children body.
class AskGuardianshipRequest {
  const AskGuardianshipRequest({
    required this.hospitalId,
    required this.childName,
    required this.birthDate,
    required this.gender,
    required this.relationship,
    this.childId,
  });

  final String hospitalId;
  final String childName;
  final DateTime birthDate;
  final Gender gender;
  final GuardianRelationship relationship;

  /// A child the person already looks after at another hospital.
  final String? childId;

  Map<String, dynamic> toJson() => {
    'hospitalId': hospitalId,
    'childName': childName,
    'birthDate': isoDay(birthDate),
    'gender': gender.wire,
    'relationship': relationship.wire,
    'childId': childId,
  };
}
