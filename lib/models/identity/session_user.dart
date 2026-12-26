import '../../enums/identity/care_state.dart';
import '../../enums/identity/user_type.dart';
import '../../enums/ui/picker_style.dart';
import '../../enums/ui/app_language.dart';
import 'own_identity.dart';

/// GET /api/auth/me (LoginSessionDto).
class SessionUser {
  const SessionUser({
    required this.userId,
    required this.name,
    required this.userType,
    this.username,
    this.pickerStyle,
    this.language,
    this.careState = CareState.ready,
    this.adultAge = 18,
    this.identity = const OwnIdentity(),
  });

  final String userId;
  final String name;
  final UserType userType;
  final String? username;

  /// The person's date and time picker look; null follows the device's platform.
  final PickerStyle? pickerStyle;

  /// Null when they never chose one.
  final AppLanguage? language;

  /// Whether the person can use the app for their own care.
  final CareState careState;

  /// Full years from which somebody manages their own care.
  final int adultAge;

  final OwnIdentity identity;

  String get firstName => name.trim().split(' ').first;

  SessionUser copyWith({required PickerStyle? pickerStyle}) => SessionUser(
    userId: userId,
    name: name,
    userType: userType,
    username: username,
    pickerStyle: pickerStyle,
    language: language,
    careState: careState,
    adultAge: adultAge,
    identity: identity,
  );

  factory SessionUser.fromJson(Map<String, dynamic> json) => SessionUser(
    userId: json['userId'] as String,
    name: json['name'] as String,
    userType: UserType.fromWire(json['userType'] as String),
    username: json['username'] as String?,
    pickerStyle: PickerStyle.fromWire(json['pickerStyle'] as String?),
    language: AppLanguage.fromWire(json['language'] as String?),
    careState: CareState.fromWire(json['careState'] as String?),
    adultAge: (json['adultAge'] as num?)?.toInt() ?? 18,
    identity: OwnIdentity.fromJson(json['identity'] as Map<String, dynamic>?),
  );
}
