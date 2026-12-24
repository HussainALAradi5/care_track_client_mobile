import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/route_paths.dart';
import '../../enums/notifications/notification_link_type.dart';
import '../../models/notifications/app_notification.dart';
import '../../utilities/notifications/notification_route.dart';
import '../auth/auth_controller.dart';
import '../care/patient_context_controller.dart';
import '../care/visit_controller.dart';
import '../diagnostics/my_tests_controller.dart';
import '../diagnostics/test_order_controller.dart';
import '../diagnostics/tests_to_review_controller.dart';
import '../identity/care_mode_controller.dart';
import '../identity/staff_context_controller.dart';
import '../pharmacy/my_prescriptions_controller.dart';
import '../workforce/my_rooms_controller.dart';
import '../privacy/my_privacy_requests_controller.dart';
import 'notification_inbox_controller.dart';

const _ownCare = {NotificationLinkType.prescription, NotificationLinkType.testResult};

/// Always work, also for staff who look at their own care.
const _work = {NotificationLinkType.testOrder, NotificationLinkType.visit};

/// What opening a notification does, from the inbox or a toast: picks its Hospital, marks it read, and says where to go.
class NotificationOpener {
  NotificationOpener(this._ref);

  final Ref _ref;

  Future<String?> open(AppNotification notification) async {
    final isStaff = _ref.read(authControllerProvider).value?.userType.isStaff ?? false;
    final ownCare = _ownCare.contains(notification.linkType);
    final work = _work.contains(notification.linkType);
    final staffSide = isStaff && !ownCare && (work || !_ref.read(careModeProvider));
    final path = notificationRoute(notification.linkType, staff: staffSide, linkId: notification.linkId);
    _selectHospital(notification.hospitalId, staffSide);
    _forget(notification.linkType);
    await _ref.read(notificationInboxProvider.notifier).markRead(notification);
    // A work notification opened from My care goes back to work; one about their own care opens My care.
    if (isStaff && path != null && (ownCare || path.startsWith(RoutePaths.staff))) {
      await _ref.read(careModeProvider.notifier).set(ownCare);
    }
    return path;
  }

  /// One already open may have changed since, so it is read again.
  void _forget(NotificationLinkType type) {
    switch (type) {
      case NotificationLinkType.prescription:
        _ref.invalidate(myPrescriptionsProvider);
        _ref.invalidate(myPrescriptionProvider);
      case NotificationLinkType.testResult:
        _ref.invalidate(myTestsProvider);
        _ref.invalidate(myTestProvider);
      case NotificationLinkType.testOrder:
        _ref.invalidate(testsToReviewProvider);
        _ref.invalidate(testOrderProvider);
      case NotificationLinkType.visit:
        _ref.invalidate(visitProvider);
        _ref.invalidate(myRoomsProvider);
      case NotificationLinkType.myData:
        _ref.invalidate(myPrivacyRequestsProvider);
      default:
    }
  }

  void _selectHospital(String? hospitalId, bool staffSide) {
    if (hospitalId == null) return;
    if (staffSide) {
      final known = _ref.read(staffContextProvider).value?.hospitals.any((h) => h.hospitalId == hospitalId) ?? false;
      if (known) _ref.read(staffContextProvider.notifier).select(hospitalId);
    } else {
      final known = _ref.read(patientContextProvider).value?.hospitals.any((h) => h.id == hospitalId) ?? false;
      if (known) _ref.read(patientContextProvider.notifier).select(hospitalId);
    }
  }
}

final notificationOpenerProvider = Provider(NotificationOpener.new);
