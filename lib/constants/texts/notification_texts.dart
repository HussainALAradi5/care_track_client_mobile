import '../../l10n/texts.dart';
import '../../enums/notifications/notification_link_type.dart';

/// Text of the notifications inbox.
class NotificationTexts {
  const NotificationTexts._();

  static String get title => texts.notificationTitle;
  static String get empty => texts.notificationEmpty;
  static String get emptyHint => texts.notificationEmptyHint;
  static String get markAllRead => texts.notificationMarkAllRead;
  static String get openInbox => texts.notificationOpenInbox;
  static String get unread => texts.notificationUnread;
  static const maxBadge = 99;
  static String get stillSending => texts.notificationStillSending;

  static String get preferencesTitle => texts.notificationPreferencesTitle;
  static String get preferencesHint => texts.notificationPreferencesHint;
  static String get preferencesProviderNote => texts.notificationPreferencesProviderNote;
  static String get inApp => texts.notificationInApp;
  static String get push => texts.notificationPush;
  static String get email => texts.notificationEmail;
  static String get quietHoursOn => texts.notificationQuietHoursOn;
  static String get quietHoursHint => texts.notificationQuietHoursHint;
  static String get quietStart => texts.notificationQuietStart;
  static String get quietEnd => texts.notificationQuietEnd;
  static String get preferencesSave => texts.notificationPreferencesSave;
  static String get preferencesSaved => texts.notificationPreferencesSaved;

  /// What happened, in the reader's language; the server's own words for a kind this version does not know.
  static String sentence(String type, String fallback) => _sentences[type] ?? fallback;

  static Map<String, String> get _sentences => {
    'BOOKING_CONFIRMED': texts.notificationSentencesBookingConfirmed,
    'BOOKING_REJECTED': texts.notificationSentencesBookingRejected,
    'APPOINTMENT_CANCELLED': texts.notificationSentencesAppointmentCancelled,
    'VISIT_CANCELLED': texts.notificationSentencesVisitCancelled,
    'VISIT_CANCELLED_AS_ASKED': texts.notificationSentencesVisitCancelledAsAsked,
    'VISIT_MOVED': texts.notificationSentencesVisitMoved,
    'VISIT_NOT_MOVED': texts.notificationSentencesVisitNotMoved,
    'APPOINTMENT_MOVED': texts.notificationSentencesAppointmentMoved,
    'VISIT_REMINDER': texts.notificationSentencesVisitReminder,
    'HOSPITAL_JOINED': texts.notificationSentencesHospitalJoined,
    'PRESCRIPTION_READY': texts.notificationSentencesPrescriptionReady,
    'PRESCRIPTION_CANCELLED': texts.notificationSentencesPrescriptionCancelled,
    'PAYMENT_RECORDED': texts.notificationSentencesPaymentRecorded,
    'PAYMENT_CANCELLED': texts.notificationSentencesPaymentCancelled,
    'REFUND_RECORDED': texts.notificationSentencesRefundRecorded,
    'LEAVE_APPROVED': texts.notificationSentencesLeaveApproved,
    'LEAVE_REJECTED': texts.notificationSentencesLeaveRejected,
    'STAFF_REQUEST_APPROVED': texts.notificationSentencesStaffRequestApproved,
    'STAFF_REQUEST_REJECTED': texts.notificationSentencesStaffRequestRejected,
    'PAYSLIP_APPROVED': texts.notificationSentencesPayslipApproved,
    'CHAT_MESSAGE': texts.notificationSentencesChatMessage,
    'TEST_RESULT_SENT': texts.notificationSentencesTestResultSent,
    'TEST_RESULT_URGENT': texts.notificationSentencesTestResultUrgent,
    'TEST_STOPPED': texts.notificationSentencesTestStopped,
    'TEST_RESULT_REVIEWED': texts.notificationSentencesTestResultReviewed,
    'TAKEOVER_ASKED': texts.notificationSentencesTakeoverAsked,
    'TAKEOVER_ACCEPTED': texts.notificationSentencesTakeoverAccepted,
    'TAKEOVER_DECLINED': texts.notificationSentencesTakeoverDeclined,
    'PRIVACY_REQUEST_RECEIVED': texts.notificationSentencesPrivacyRequestReceived,
    'PRIVACY_REQUEST_DUE': texts.notificationSentencesPrivacyRequestDue,
    'PRIVACY_REQUEST_ANSWERED': texts.notificationSentencesPrivacyRequestAnswered,
    'GUARDIANSHIP_ASKED': texts.notificationSentencesGuardianshipAsked,
    'GUARDIANSHIP_DECIDED': texts.notificationSentencesGuardianshipDecided,
    'GUARDIANSHIP_ENDED': texts.notificationSentencesGuardianshipEnded,
    'CHILD_GROWS_UP': texts.notificationSentencesChildGrowsUp,
    'LICENCE_EXPIRES_SOON': texts.notificationSentencesLicenceExpiresSoon,
    'LICENCE_EXPIRED': texts.notificationSentencesLicenceExpired,
    'STAFF_LICENCE_EXPIRES_SOON': texts.notificationSentencesStaffLicenceExpiresSoon,
    'STAFF_LICENCE_EXPIRED': texts.notificationSentencesStaffLicenceExpired,
  };

  /// What each kind of notification is called, by the server's NotificationType.
  static Map<String, String> get typeLabels => {
    'BOOKING_CONFIRMED': texts.notificationTypeLabelsBookingConfirmed,
    'BOOKING_REJECTED': texts.notificationTypeLabelsBookingRejected,
    'APPOINTMENT_CANCELLED': texts.notificationTypeLabelsAppointmentCancelled,
    'VISIT_CANCELLED': texts.notificationTypeLabelsVisitCancelled,
    'VISIT_CANCELLED_AS_ASKED': texts.notificationTypeLabelsVisitCancelledAsAsked,
    'VISIT_MOVED': texts.notificationTypeLabelsVisitMoved,
    'VISIT_NOT_MOVED': texts.notificationTypeLabelsVisitNotMoved,
    'APPOINTMENT_MOVED': texts.notificationTypeLabelsAppointmentMoved,
    'VISIT_REMINDER': texts.notificationTypeLabelsVisitReminder,
    'HOSPITAL_JOINED': texts.notificationTypeLabelsHospitalJoined,
    'PRESCRIPTION_READY': texts.notificationTypeLabelsPrescriptionReady,
    'PRESCRIPTION_CANCELLED': texts.notificationTypeLabelsPrescriptionCancelled,
    'PAYMENT_RECORDED': texts.notificationTypeLabelsPaymentRecorded,
    'PAYMENT_CANCELLED': texts.notificationTypeLabelsPaymentCancelled,
    'REFUND_RECORDED': texts.notificationTypeLabelsRefundRecorded,
    'LEAVE_APPROVED': texts.notificationTypeLabelsLeaveApproved,
    'LEAVE_REJECTED': texts.notificationTypeLabelsLeaveRejected,
    'STAFF_REQUEST_APPROVED': texts.notificationTypeLabelsStaffRequestApproved,
    'STAFF_REQUEST_REJECTED': texts.notificationTypeLabelsStaffRequestRejected,
    'PAYSLIP_APPROVED': texts.notificationTypeLabelsPayslipApproved,
    'CHAT_MESSAGE': texts.notificationTypeLabelsChatMessage,
    'TEST_RESULT_SENT': texts.notificationTypeLabelsTestResultSent,
    'TEST_RESULT_URGENT': texts.notificationTypeLabelsTestResultUrgent,
    'TEST_STOPPED': texts.notificationTypeLabelsTestStopped,
    'TEST_RESULT_REVIEWED': texts.notificationTypeLabelsTestResultReviewed,
    'TAKEOVER_ASKED': texts.notificationTypeLabelsTakeoverAsked,
    'TAKEOVER_ACCEPTED': texts.notificationTypeLabelsTakeoverAccepted,
    'TAKEOVER_DECLINED': texts.notificationTypeLabelsTakeoverDeclined,
    'PRIVACY_REQUEST_RECEIVED': texts.notificationTypeLabelsPrivacyRequestReceived,
    'PRIVACY_REQUEST_DUE': texts.notificationTypeLabelsPrivacyRequestDue,
    'PRIVACY_REQUEST_ANSWERED': texts.notificationTypeLabelsPrivacyRequestAnswered,
    'GUARDIANSHIP_ASKED': texts.notificationTypeLabelsGuardianshipAsked,
    'GUARDIANSHIP_DECIDED': texts.notificationTypeLabelsGuardianshipDecided,
    'GUARDIANSHIP_ENDED': texts.notificationTypeLabelsGuardianshipEnded,
    'CHILD_GROWS_UP': texts.notificationTypeLabelsChildGrowsUp,
    'LICENCE_EXPIRES_SOON': texts.notificationTypeLabelsLicenceExpiresSoon,
    'LICENCE_EXPIRED': texts.notificationTypeLabelsLicenceExpired,
    'STAFF_LICENCE_EXPIRES_SOON': texts.notificationTypeLabelsStaffLicenceExpiresSoon,
    'STAFF_LICENCE_EXPIRED': texts.notificationTypeLabelsStaffLicenceExpired,
  };

  /// What the action of a toast says, by where it opens.
  static Map<NotificationLinkType, String> get actionLabels => {
    NotificationLinkType.appointment: texts.notificationActionLabelsAppointment,
    NotificationLinkType.booking: texts.notificationActionLabelsBooking,
    NotificationLinkType.prescription: texts.notificationActionLabelsPrescription,
    NotificationLinkType.testOrder: texts.notificationActionLabelsTestOrder,
    NotificationLinkType.testResult: texts.notificationActionLabelsTestResult,
    NotificationLinkType.visit: texts.notificationActionLabelsVisit,
    NotificationLinkType.payment: texts.notificationActionLabelsPayment,
    NotificationLinkType.refund: texts.notificationActionLabelsRefund,
    NotificationLinkType.leaveRequest: texts.notificationActionLabelsLeaveRequest,
    NotificationLinkType.staffRequest: texts.notificationActionLabelsStaffRequest,
    NotificationLinkType.payslips: texts.notificationActionLabelsPayslips,
    NotificationLinkType.myData: texts.notificationActionLabelsMyData,
    NotificationLinkType.myFamily: texts.notificationActionLabelsMyFamily,
    NotificationLinkType.myLicence: texts.notificationActionLabelsMyLicence,
    NotificationLinkType.chatConversation: texts.notificationActionLabelsChatConversation,
  };
}
