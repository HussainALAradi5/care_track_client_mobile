import '../l10n/texts.dart';

/// App-wide limits and keys.
class AppConstants {
  const AppConstants._();

  static const appName = 'CareTrack';
  static String get tagline => texts.appTagline;
  static const pageSize = 20;
  static const searchPageSize = 20;

  /// The status filter of a picker that offers only what is in use.
  static const activeStatus = 'ACTIVE';
  static const maxEnrollments = 50;
  static const maxStaffHospitals = 50;
  static const clockTick = Duration(seconds: 30);
  static const connectTimeout = Duration(seconds: 15);
  static const receiveTimeout = Duration(seconds: 30);

  /// How far from the visible area, in logical pixels, a picture is loaded, and how far it is let go again.
  static const loadNearScreen = 200.0;
  static const keepNearScreen = 800.0;
  static const minimumSpinner = Duration(milliseconds: 300);
  static const doneTickVisible = Duration(milliseconds: 1200);

  static const languageKey = 'caretrack.language';

  /// A choice made while signed out, which still has to reach the account.
  static const languageChosenKey = 'caretrack.languageChosen';
  static const themeModeKey = 'caretrack.themeMode';
  static const hospitalKey = 'caretrack.hospital';
  static const staffHospitalKey = 'caretrack.staffHospital';
  static const staffOrganizationKey = 'caretrack.staffOrganization';
  static const careModeKey = 'caretrack.careMode';

  /// The reason for reminders was shown once, and the phone's own question was asked once.
  static const remindersOfferedKey = 'caretrack.remindersOffered';
  static const remindersAskedKey = 'caretrack.remindersAsked';
  static const tokenKey = 'caretrack.tokens';
}
