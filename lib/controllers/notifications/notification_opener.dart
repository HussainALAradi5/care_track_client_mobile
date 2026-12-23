import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/route_paths.dart';
import '../../enums/notifications/notification_link_type.dart';
import '../../models/notifications/app_notification.dart';
import '../../utilities/notifications/notification_route.dart';
import '../auth/auth_controller.dart';
import '../care/patient_context_controller.dart';
import '../identity/care_mode_controller.dart';
import '../identity/staff_context_controller.dart';
import '../pharmacy/my_prescriptions_controller.dart';
import 'notification_inbox_controller.dart';

/// What opening a notification does, from the inbox or a toast: picks its Hospital, marks it read, and says where to go.
class NotificationOpener {
  NotificationOpener(this._ref);

  final Ref _ref;

  Future<String?> open(AppNotification notification) async {
    final isStaff = _ref.read(authControllerProvider).value?.userType.isStaff ?? false;
    final ownCare = notification.linkType == NotificationLinkType.prescription;
    final staffSide = isStaff && !ownCare && !_ref.read(careModeProvider);
    final path = notificationRoute(notification.linkType, staff: staffSide, linkId: notification.linkId);
    _selectHospital(notification.hospitalId, staffSide);
    if (ownCare) {
      // One already open may have been cancelled or collected since.
      _ref.invalidate(myPrescriptionsProvider);
      _ref.invalidate(myPrescriptionProvider);
    }
    await _ref.read(notificationInboxProvider.notifier).markRead(notification);
    // A work notification opened from My care goes back to work; one about their own care opens My care.
    if (isStaff && path != null && (ownCare || path.startsWith(RoutePaths.staff))) {
      await _ref.read(careModeProvider.notifier).set(ownCare);
    }
    return path;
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
