import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../ui/app_toast_controller.dart';
import '../guardians/person_switch.dart';
import '../guardians/family_controller.dart';
import '../../constants/texts/family_texts.dart';
import '../../models/ui/app_toast.dart';
import '../../models/guardians/my_child.dart';
import '../../models/guardians/child_in_care.dart';
import '../../constants/route_paths.dart';
import '../../enums/notifications/notification_link_type.dart';
import '../../models/notifications/app_notification.dart';
import '../../utilities/notifications/notification_route.dart';
import '../auth/auth_controller.dart';
import '../billing/my_payments_controller.dart';
import '../care/appointments_controller.dart';
import '../care/patient_context_controller.dart';
import '../care/visit_controller.dart';
import '../care/visit_news.dart';
import '../diagnostics/my_tests_controller.dart';
import '../diagnostics/test_order_controller.dart';
import '../diagnostics/tests_to_review_controller.dart';
import '../identity/care_mode_controller.dart';
import '../identity/staff_context_controller.dart';
import '../pharmacy/my_prescriptions_controller.dart';
import '../workforce/my_licences_controller.dart';
import '../workforce/my_rooms_controller.dart';
import '../privacy/my_privacy_requests_controller.dart';
import 'notification_inbox_controller.dart';

/// About somebody's care as a patient: opened as the person it is about.
const _asPatient = {
  NotificationLinkType.appointment,
  NotificationLinkType.booking,
  NotificationLinkType.prescription,
  NotificationLinkType.testResult,
  NotificationLinkType.payment,
  NotificationLinkType.refund,
  NotificationLinkType.myData,
};

const _ownCare = {
  NotificationLinkType.prescription,
  NotificationLinkType.testResult,
  NotificationLinkType.payment,
  NotificationLinkType.refund,
};

/// Sent only to patients, also where staff get news of the same kind of link for their work.
const _hospitalJoined = 'HOSPITAL_JOINED';
const _ownCareTypes = {'VISIT_REMINDER', _hospitalJoined};

/// Always work, also for staff who look at their own care.
const _work = {NotificationLinkType.testOrder, NotificationLinkType.visit};

/// What opening a notification does, from the inbox or a toast: picks its Hospital, marks it read, and says where to go.
class NotificationOpener {
  NotificationOpener(this._ref);

  final Ref _ref;

  Future<String?> open(AppNotification notification) async {
    final isStaff = _ref.read(authControllerProvider).value?.userType.isStaff ?? false;
    final isChild = notification.aboutPatientId != null && _asPatient.contains(notification.linkType);
    final ownCare = isChild || _ownCare.contains(notification.linkType) || _ownCareTypes.contains(notification.type);
    final work = _work.contains(notification.linkType);
    final staffSide = isStaff && !ownCare && (work || !_ref.read(careModeProvider));
    final path = notificationRoute(notification.linkType, staff: staffSide, linkId: notification.linkId);
    if (!staffSide && _asPatient.contains(notification.linkType) && !await _selectPerson(notification.aboutPatientId)) {
      return RoutePaths.family;
    }
    if (notification.type == _hospitalJoined) {
      // The list from before does not have it yet.
      _ref.invalidate(patientContextProvider);
      await _ref.read(patientContextProvider.future).then((_) {}, onError: (Object _) {});
    }
    _selectHospital(notification.hospitalId, staffSide);
    _forget(notification.linkType);
    await _ref.read(notificationInboxProvider.notifier).markRead(notification);
    // A work notification opened from My care goes back to work; one about their own care opens My care.
    if (isStaff && path != null && (ownCare || path.startsWith(RoutePaths.staff))) {
      await _ref.read(careModeProvider.notifier).set(ownCare);
    }
    return path;
  }

  /// Where a tapped reminder of the phone goes: the visits of the person it is about, at its Hospital, read again.
  Future<String> openVisits({required String hospitalId, String? childId}) async {
    if (!await _selectPerson(childId)) return RoutePaths.family;
    // The person's Hospitals may still be loading when the alert started the app.
    await _ref.read(patientContextProvider.future).then((_) {}, onError: (Object _) {});
    _selectHospital(hospitalId, false);
    _ref.invalidate(appointmentsProvider);
    if (_ref.read(authControllerProvider).value?.userType.isStaff ?? false) {
      await _ref.read(careModeProvider.notifier).set(true);
    }
    return RoutePaths.visits;
  }

  /// The child the news is about, else the person themself. False when they no longer look after the child.
  Future<bool> _selectPerson(String? childId) async {
    ChildInCare? child;
    if (childId != null) {
      final children = await _ref.read(familyProvider.future).catchError((Object _) => const <MyChild>[]);
      child = ChildInCare.of(children).where((person) => person.id == childId).firstOrNull;
      if (child == null) {
        _ref.read(appToastProvider.notifier).show(AppToast(message: FamilyTexts.accessEnded));
        return false;
      }
    }
    await _ref.read(personSwitchProvider.notifier).switchTo(child);
    return true;
  }

  /// One already open may have changed since, so it is read again.
  void _forget(NotificationLinkType type) {
    switch (type) {
      case NotificationLinkType.appointment || NotificationLinkType.booking:
        visitNewsProviders.forEach(_ref.invalidate);
      case NotificationLinkType.prescription:
        _ref.invalidate(myPrescriptionsProvider);
        _ref.invalidate(myPrescriptionProvider);
      case NotificationLinkType.payment || NotificationLinkType.refund:
        _ref.invalidate(myOpenChargesProvider);
        _ref.invalidate(myReceiptsProvider);
        _ref.invalidate(myReceiptProvider);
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
      case NotificationLinkType.myLicence:
        _ref.invalidate(myLicencesProvider);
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
