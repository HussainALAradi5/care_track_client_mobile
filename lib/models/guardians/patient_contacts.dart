import 'guardian_contact.dart';
import 'next_of_kin.dart';

/// Server PatientContactsDto: whom staff call about a patient.
class PatientContacts {
  const PatientContacts({
    required this.birthDate,
    required this.isChild,
    required this.guardians,
    required this.nextOfKin,
  });

  final DateTime? birthDate;
  final bool isChild;
  final List<GuardianContact> guardians;
  final NextOfKin nextOfKin;

  factory PatientContacts.fromJson(Map<String, dynamic> json) => PatientContacts(
    birthDate: json['birthDate'] == null ? null : DateTime.parse(json['birthDate'] as String),
    isChild: json['isChild'] as bool,
    guardians: [
      for (final g in json['guardians'] as List<dynamic>) GuardianContact.fromJson(g as Map<String, dynamic>),
    ],
    nextOfKin: NextOfKin.fromJson(json['nextOfKin'] as Map<String, dynamic>),
  );
}
