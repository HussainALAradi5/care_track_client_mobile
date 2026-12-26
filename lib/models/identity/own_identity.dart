import 'person_names.dart';

/// The person's own names and what is known about their ID card (OwnIdentityDto).
class OwnIdentity {
  const OwnIdentity({
    this.names = const PersonNames(),
    this.canChangeName = false,
    this.isCardChecked = false,
    this.cprEnd,
  });

  final PersonNames names;
  final bool canChangeName;
  final bool isCardChecked;

  /// The last three digits of the CPR.
  final String? cprEnd;

  factory OwnIdentity.fromJson(Map<String, dynamic>? json) => OwnIdentity(
    names: PersonNames(
      first: json?['firstName'] as String? ?? '',
      middle: json?['middleName'] as String? ?? '',
      family: json?['familyName'] as String? ?? '',
    ),
    canChangeName: json?['canChangeName'] as bool? ?? false,
    isCardChecked: json?['isCardChecked'] as bool? ?? false,
    cprEnd: json?['cprEnd'] as String?,
  );
}
