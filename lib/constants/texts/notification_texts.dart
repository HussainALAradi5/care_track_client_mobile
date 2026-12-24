import '../../enums/notifications/notification_link_type.dart';

/// Text of the notifications inbox.
class NotificationTexts {
  const NotificationTexts._();

  static const title = 'Notifications';
  static const empty = 'Nothing new';
  static const emptyHint = 'Updates about your bookings, visits and requests appear here.';
  static const markAllRead = 'Mark all as read';
  static const openInbox = 'Open notifications';
  static const unread = 'Unread';
  static const maxBadge = 99;
  static const stillSending = 'Something is still being saved. Open this from your notifications when it is done.';

  static const preferencesTitle = 'Notifications';
  static const preferencesHint = 'Choose how each kind of news reaches you. Your inbox always keeps a copy.';
  static const preferencesProviderNote = 'In the app works now; push and email are saved for when they are connected.';
  static const inApp = 'In the app';
  static const push = 'Push';
  static const email = 'Email';
  static const quietHoursOn = 'Use quiet hours';
  static const quietHoursHint =
      'During quiet hours nothing pops up; your inbox still fills. Times follow the hospital clock.';
  static const quietStart = 'From';
  static const quietEnd = 'To';
  static const preferencesSave = 'Save notification settings';
  static const preferencesSaved = 'Notification settings saved.';

  /// What each kind of notification is called, by the server's NotificationType.
  static const typeLabels = {
    'BOOKING_CONFIRMED': 'Booking confirmed',
    'BOOKING_REJECTED': 'Booking declined',
    'APPOINTMENT_CANCELLED': 'Appointment cancelled',
    'PRESCRIPTION_READY': 'New prescription',
    'PRESCRIPTION_CANCELLED': 'Prescription cancelled',
    'PAYMENT_RECORDED': 'Payment recorded',
    'REFUND_RECORDED': 'Refund recorded',
    'LEAVE_APPROVED': 'Leave approved',
    'LEAVE_REJECTED': 'Leave declined',
    'STAFF_REQUEST_APPROVED': 'HR request approved',
    'STAFF_REQUEST_REJECTED': 'HR request declined',
    'PAYSLIP_APPROVED': 'Payslip approved',
    'CHAT_MESSAGE': 'New message',
    'TEST_RESULT_SENT': 'Test result to review',
    'TEST_RESULT_URGENT': 'Urgent test result',
    'TEST_STOPPED': 'Test could not be done',
    'TEST_RESULT_REVIEWED': 'Your result is ready',
    'TAKEOVER_ASKED': 'Asked to take over a visit',
    'TAKEOVER_ACCEPTED': 'Visit taken over',
    'TAKEOVER_DECLINED': 'Takeover declined',
    'PRIVACY_REQUEST_RECEIVED': 'New privacy request',
    'PRIVACY_REQUEST_DUE': 'Privacy request due soon',
    'PRIVACY_REQUEST_ANSWERED': 'Privacy request answered',
    'LICENCE_EXPIRES_SOON': 'Your licence ends soon',
    'LICENCE_EXPIRED': 'Your licence ended',
    'STAFF_LICENCE_EXPIRES_SOON': "Somebody's licence ends soon",
    'STAFF_LICENCE_EXPIRED': "Somebody's licence ended",
  };

  /// What the action of a toast says, by where it opens.
  static const actionLabels = {
    NotificationLinkType.appointment: 'View appointment',
    NotificationLinkType.booking: 'View booking',
    NotificationLinkType.prescription: 'View prescription',
    NotificationLinkType.testOrder: 'View test',
    NotificationLinkType.testResult: 'View result',
    NotificationLinkType.visit: 'Open visit',
    NotificationLinkType.payment: 'View visits',
    NotificationLinkType.refund: 'View visits',
    NotificationLinkType.leaveRequest: 'View leave',
    NotificationLinkType.staffRequest: 'View request',
    NotificationLinkType.payslips: 'View payslips',
    NotificationLinkType.myData: 'View answer',
    NotificationLinkType.myFamily: 'Open My family',
    NotificationLinkType.myLicence: 'View licence',
    NotificationLinkType.chatConversation: 'Open conversation',
  };
}
