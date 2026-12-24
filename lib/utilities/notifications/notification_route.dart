import '../../constants/route_paths.dart';
import '../../enums/notifications/notification_link_type.dart';

/// The screen a notification opens; null for what only the website has.
String? notificationRoute(NotificationLinkType type, {required bool staff, String? linkId}) => switch (type) {
  NotificationLinkType.booking => staff ? RoutePaths.staffQueue : RoutePaths.requests,
  NotificationLinkType.appointment ||
  NotificationLinkType.payment ||
  NotificationLinkType.refund => staff ? RoutePaths.staffVisits : RoutePaths.visits,
  // Always the person's own prescription, whoever they are at work.
  NotificationLinkType.prescription => linkId == null ? RoutePaths.prescriptions : RoutePaths.prescription(linkId),
  // Always the doctor's work, also while they look at their own care.
  NotificationLinkType.testOrder => linkId == null ? RoutePaths.staffResults : RoutePaths.staffResult(linkId),
  NotificationLinkType.visit => linkId == null ? RoutePaths.staffVisits : RoutePaths.staffVisit(linkId),
  NotificationLinkType.testResult => linkId == null ? RoutePaths.results : RoutePaths.result(linkId),
  NotificationLinkType.staffRequest => RoutePaths.staffRequests,
  NotificationLinkType.leaveRequest => RoutePaths.staffLeave,
  NotificationLinkType.payslips => RoutePaths.staffPayslips,
  NotificationLinkType.myData => RoutePaths.privacy,
  NotificationLinkType.myFamily => RoutePaths.family,
  NotificationLinkType.myLicence => RoutePaths.profile,
  NotificationLinkType.privacyRequests || NotificationLinkType.guardianships || NotificationLinkType.licences => null,
  NotificationLinkType.chatConversation => linkId == null ? RoutePaths.chat : RoutePaths.chatThread(linkId),
};
