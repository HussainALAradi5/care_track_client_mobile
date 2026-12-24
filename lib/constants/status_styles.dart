import '../l10n/texts.dart';

import 'package:flutter/material.dart';

import '../enums/care/appointment_status.dart';
import '../enums/care/booking_status.dart';
import '../enums/privacy/privacy_request_outcome.dart';
import '../enums/privacy/privacy_request_status.dart';
import '../enums/ui/status_tone.dart';
import '../enums/workforce/leave_status.dart';
import '../enums/workforce/staff_request_status.dart';
import '../models/ui/status_style.dart';

class StatusStyles {
  const StatusStyles._();

  static Map<BookingStatus, StatusStyle> get booking => {
    BookingStatus.requested: StatusStyle(
      label: texts.statusStylesBookingRequested,
      tone: StatusTone.info,
      icon: Icons.hourglass_top_rounded,
    ),
    BookingStatus.confirmed: StatusStyle(
      label: texts.statusStylesBookingConfirmed,
      tone: StatusTone.success,
      icon: Icons.check_circle_rounded,
    ),
    BookingStatus.cancelled: StatusStyle(
      label: texts.statusStylesBookingCancelled,
      tone: StatusTone.neutral,
      icon: Icons.undo_rounded,
    ),
    BookingStatus.rejected: StatusStyle(
      label: texts.statusStylesBookingRejected,
      tone: StatusTone.danger,
      icon: Icons.block_rounded,
    ),
    BookingStatus.expired: StatusStyle(
      label: texts.statusStylesBookingExpired,
      tone: StatusTone.warning,
      icon: Icons.timer_off_rounded,
    ),
  };

  static Map<StaffRequestStatus, StatusStyle> get staffRequest => {
    StaffRequestStatus.requested: StatusStyle(
      label: texts.statusStylesStaffRequestRequested,
      tone: StatusTone.info,
      icon: Icons.hourglass_top_rounded,
    ),
    StaffRequestStatus.approved: StatusStyle(
      label: texts.statusStylesStaffRequestApproved,
      tone: StatusTone.success,
      icon: Icons.check_circle_rounded,
    ),
    StaffRequestStatus.rejected: StatusStyle(
      label: texts.statusStylesStaffRequestRejected,
      tone: StatusTone.danger,
      icon: Icons.cancel_rounded,
    ),
    StaffRequestStatus.cancelled: StatusStyle(
      label: texts.statusStylesStaffRequestCancelled,
      tone: StatusTone.neutral,
      icon: Icons.block_rounded,
    ),
  };

  static Map<PrivacyRequestStatus, StatusStyle> get privacyRequest => {
    PrivacyRequestStatus.waiting: StatusStyle(
      label: texts.statusStylesPrivacyRequestWaiting,
      tone: StatusTone.info,
      icon: Icons.hourglass_top_rounded,
    ),
    PrivacyRequestStatus.answered: StatusStyle(
      label: texts.statusStylesPrivacyRequestAnswered,
      tone: StatusTone.success,
      icon: Icons.check_circle_rounded,
    ),
    PrivacyRequestStatus.withdrawn: StatusStyle(
      label: texts.statusStylesPrivacyRequestWithdrawn,
      tone: StatusTone.neutral,
      icon: Icons.block_rounded,
    ),
  };

  static Map<PrivacyRequestOutcome, StatusStyle> get privacyOutcome => {
    PrivacyRequestOutcome.done: StatusStyle(
      label: texts.statusStylesPrivacyOutcomeDone,
      tone: StatusTone.success,
      icon: Icons.check_circle_rounded,
    ),
    PrivacyRequestOutcome.partly: StatusStyle(
      label: texts.statusStylesPrivacyOutcomePartly,
      tone: StatusTone.warning,
      icon: Icons.rule_rounded,
    ),
    PrivacyRequestOutcome.refused: StatusStyle(
      label: texts.statusStylesPrivacyOutcomeRefused,
      tone: StatusTone.danger,
      icon: Icons.cancel_rounded,
    ),
  };

  static Map<LeaveStatus, StatusStyle> get leave => {
    LeaveStatus.requested: StatusStyle(
      label: texts.statusStylesLeaveRequested,
      tone: StatusTone.info,
      icon: Icons.hourglass_top_rounded,
    ),
    LeaveStatus.approved: StatusStyle(
      label: texts.statusStylesLeaveApproved,
      tone: StatusTone.success,
      icon: Icons.check_circle_rounded,
    ),
    LeaveStatus.rejected: StatusStyle(
      label: texts.statusStylesLeaveRejected,
      tone: StatusTone.danger,
      icon: Icons.cancel_rounded,
    ),
    LeaveStatus.cancelled: StatusStyle(
      label: texts.statusStylesLeaveCancelled,
      tone: StatusTone.neutral,
      icon: Icons.block_rounded,
    ),
  };

  static Map<AppointmentStatus, StatusStyle> get appointment => {
    AppointmentStatus.scheduled: StatusStyle(
      label: texts.statusStylesAppointmentScheduled,
      tone: StatusTone.info,
      icon: Icons.event_rounded,
    ),
    AppointmentStatus.cancelled: StatusStyle(
      label: texts.statusStylesAppointmentCancelled,
      tone: StatusTone.neutral,
      icon: Icons.event_busy_rounded,
    ),
    AppointmentStatus.checkedIn: StatusStyle(
      label: texts.statusStylesAppointmentCheckedIn,
      tone: StatusTone.success,
      icon: Icons.how_to_reg_rounded,
    ),
    AppointmentStatus.noShow: StatusStyle(
      label: texts.statusStylesAppointmentNoShow,
      tone: StatusTone.danger,
      icon: Icons.person_off_rounded,
    ),
    AppointmentStatus.inProgress: StatusStyle(
      label: texts.statusStylesAppointmentInProgress,
      tone: StatusTone.warning,
      icon: Icons.medical_services_rounded,
    ),
    AppointmentStatus.completed: StatusStyle(
      label: texts.statusStylesAppointmentCompleted,
      tone: StatusTone.success,
      icon: Icons.task_alt_rounded,
    ),
    AppointmentStatus.notSeen: StatusStyle(
      label: texts.statusStylesAppointmentNotSeen,
      tone: StatusTone.warning,
      icon: Icons.schedule_rounded,
    ),
  };
}
