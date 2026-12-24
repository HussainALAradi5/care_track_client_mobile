import '../../l10n/texts.dart';

/// Text of My team and My department.
class TeamTexts {
  const TeamTexts._();

  static String get navTeam => texts.teamNavTeam;
  static String get teamTitle => texts.teamTeamTitle;
  static String get teamSubtitle => texts.teamTeamSubtitle;
  static String get teamEmpty => texts.teamTeamEmpty;
  static String get teamEmptyHint => texts.teamTeamEmptyHint;
  static String reports(int count) => texts.teamReports(count);

  static String get navDepartment => texts.teamNavDepartment;
  static String get departmentTitle => texts.teamDepartmentTitle;
  static String get departmentSubtitle => texts.teamDepartmentSubtitle;
  static String get departmentEmpty => texts.teamDepartmentEmpty;
  static String get departmentEmptyHint => texts.teamDepartmentEmptyHint;
  static String people(int count) => texts.teamPeople(count);
  static String get you => texts.teamYou;
  static String get main => texts.teamMain;
  static String get noOne => texts.teamNoOne;
}
