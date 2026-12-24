import '../../enums/guardians/guardian_relationship.dart';
import '../../enums/guardians/guardianship_status.dart';

/// Server MyChildDto: a child of the signed-in person at one hospital.
class MyChild {
  const MyChild({
    required this.id,
    required this.hospitalId,
    required this.hospitalName,
    required this.organizationId,
    required this.childId,
    required this.childName,
    required this.birthDate,
    required this.relationship,
    required this.status,
    required this.endsOn,
  });

  final String id;
  final String hospitalId;
  final String hospitalName;
  final String organizationId;

  /// Only while the person may act for the child.
  final String? childId;
  final String childName;
  final DateTime birthDate;
  final GuardianRelationship relationship;
  final GuardianshipStatus status;
  final DateTime endsOn;

  bool get isWaiting => status == GuardianshipStatus.waiting;
  bool get isConfirmed => status == GuardianshipStatus.confirmed;

  factory MyChild.fromJson(Map<String, dynamic> json) => MyChild(
    id: json['id'] as String,
    hospitalId: json['hospitalId'] as String,
    hospitalName: json['hospitalName'] as String,
    organizationId: json['organizationId'] as String,
    childId: json['childId'] as String?,
    childName: json['childName'] as String,
    birthDate: DateTime.parse(json['birthDate'] as String),
    relationship: GuardianRelationship.fromWire(json['relationship'] as String),
    status: GuardianshipStatus.fromWire(json['status'] as String),
    endsOn: DateTime.parse(json['endsOn'] as String),
  );
}
