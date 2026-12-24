import '../../utilities/text/isolate.dart';
import '../../l10n/texts.dart';

/// Text of the Attendance screen.
class AttendanceTexts {
  const AttendanceTexts._();

  static String get nav => texts.attendanceNav;
  static String get title => texts.attendanceTitle;
  static String get subtitle => texts.attendanceSubtitle;
  static String get notAssigned => texts.attendanceNotAssigned;
  static String hours(String days, String start, String end) => '$days · $start–$end';
  static String get noHours => texts.attendanceNoHours;
  static String get offDay => texts.attendanceOffDay;
  static String onShift(String time) => texts.attendanceOnShift(isolate(time));
  static String onLeave(String type) => texts.attendanceOnLeave(isolate(type));
  static String get clockIn => texts.attendanceClockIn;
  static String get clockOut => texts.attendanceClockOut;
  static String get clockedIn => texts.attendanceClockedIn;
  static String get clockedOut => texts.attendanceClockedOut;
  static String inAt(String time) => texts.attendanceInAt(isolate(time));
  static String outAt(String time) => texts.attendanceOutAt(isolate(time));
  static String late(String minutes) => texts.attendanceLate(isolate(minutes));
  static String worked(String minutes) => texts.attendanceWorked(isolate(minutes));
  static String get historyTitle => texts.attendanceHistoryTitle;
  static String get noHistory => texts.attendanceNoHistory;
  static String get teamTitle => texts.attendanceTeamTitle;
  static String get teamLead => texts.attendanceTeamLead;
  static String expected(String time) => texts.attendanceExpected(isolate(time));
  static String hoursMinutes(int hours, String rest) => texts.attendanceHoursMinutes(hours, isolate(rest));
  static String minutes(int minutes) => texts.attendanceMinutes(minutes);

  static List<String> get weekDays => [
    texts.attendanceWeekDays1,
    texts.attendanceWeekDays2,
    texts.attendanceWeekDays3,
    texts.attendanceWeekDays4,
    texts.attendanceWeekDays5,
    texts.attendanceWeekDays6,
    texts.attendanceWeekDays7,
  ];
  static const weekWire = ['SUNDAY', 'MONDAY', 'TUESDAY', 'WEDNESDAY', 'THURSDAY', 'FRIDAY', 'SATURDAY'];
}
