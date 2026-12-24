import '../../enums/identity/user_type.dart';
import '../../enums/workforce/licence_state.dart';

/// Server LicenceDto: one person's licence; without one only the person and the state are filled.
class Licence {
  const Licence({
    required this.userType,
    required this.state,
    required this.mayPrescribeSemiControlled,
    this.number,
    this.issuedOn,
    this.expiresOn,
  });

  final UserType userType;
  final LicenceState state;
  final bool mayPrescribeSemiControlled;
  final String? number;
  final DateTime? issuedOn;

  /// The last day it counts.
  final DateTime? expiresOn;

  factory Licence.fromJson(Map<String, dynamic> json) {
    DateTime? day(String key) => json[key] == null ? null : DateTime.parse(json[key] as String);
    return Licence(
      userType: UserType.fromWire(json['userType'] as String),
      state: LicenceState.fromWire(json['state'] as String),
      mayPrescribeSemiControlled: json['mayPrescribeSemiControlled'] as bool,
      number: json['number'] as String?,
      issuedOn: day('issuedOn'),
      expiresOn: day('expiresOn'),
    );
  }
}
