import '../l10n/texts.dart';

import 'package:flutter/material.dart';

import '../enums/ui/status_tone.dart';
import '../enums/workforce/day_attendance_status.dart';
import '../models/ui/status_style.dart';

/// How each day status reads and looks.
class AttendanceStyles {
  const AttendanceStyles._();

  static Map<DayAttendanceStatus, StatusStyle> get day => {
    DayAttendanceStatus.present: StatusStyle(
      label: texts.attendanceStylesDayPresent,
      tone: StatusTone.success,
      icon: Icons.check_circle_rounded,
    ),
    DayAttendanceStatus.late: StatusStyle(
      label: texts.attendanceStylesDayLate,
      tone: StatusTone.warning,
      icon: Icons.schedule_rounded,
    ),
    DayAttendanceStatus.absent: StatusStyle(
      label: texts.attendanceStylesDayAbsent,
      tone: StatusTone.danger,
      icon: Icons.person_off_rounded,
    ),
    DayAttendanceStatus.onLeave: StatusStyle(
      label: texts.attendanceStylesDayOnLeave,
      tone: StatusTone.info,
      icon: Icons.flight_takeoff_rounded,
    ),
    DayAttendanceStatus.offDay: StatusStyle(
      label: texts.attendanceStylesDayOffDay,
      tone: StatusTone.neutral,
      icon: Icons.weekend_rounded,
    ),
    DayAttendanceStatus.notInYet: StatusStyle(
      label: texts.attendanceStylesDayNotInYet,
      tone: StatusTone.info,
      icon: Icons.hourglass_top_rounded,
    ),
    DayAttendanceStatus.noSchedule: StatusStyle(
      label: texts.attendanceStylesDayNoSchedule,
      tone: StatusTone.neutral,
      icon: Icons.help_rounded,
    ),
  };
}
