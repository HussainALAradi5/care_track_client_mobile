import '../../utilities/text/isolate.dart';
import '../../l10n/texts.dart';
import '../../enums/identity/presence_verification_method.dart';

/// Text of the staff screens: the booking queue, the appointments desk and the staff overview.
class StaffTexts {
  const StaffTexts._();

  static String get navQueue => texts.staffNavQueue;
  static String get navDesk => texts.staffNavDesk;
  static String get navShifts => texts.staffNavShifts;
  static String get navMore => texts.staffNavMore;

  static String get queueTitle => texts.staffQueueTitle;
  static String get queueSubtitle => texts.staffQueueSubtitle;
  static String get queueEmpty => texts.staffQueueEmpty;
  static String get queueEmptyHint => texts.staffQueueEmptyHint;
  static String get confirm => texts.staffConfirm;
  static String get confirmed => texts.staffConfirmed;
  static String get reject => texts.staffReject;
  static String get rejectTitle => texts.staffRejectTitle;
  static String get rejectBody => texts.staffRejectBody;
  static String get rejectReason => texts.staffRejectReason;
  static String get rejected => texts.staffRejected;
  static String withClinician(String clinician) => texts.staffWithClinician(isolate(clinician));

  static String get deskTitle => texts.staffDeskTitle;
  static String get deskSubtitle => texts.staffDeskSubtitle;
  static String get deskEmpty => texts.staffDeskEmpty;
  static String get deskEmptyHint => texts.staffDeskEmptyHint;
  static String get waitingToArrive => texts.staffWaitingToArrive;
  static String get checkedInTab => texts.staffCheckedInTab;
  static String get checkIn => texts.staffCheckIn;
  static String get checkInTitle => texts.staffCheckInTitle;
  static String get checkedIn => texts.staffCheckedIn;
  static String get noShow => texts.staffNoShow;
  static String get noShowTitle => texts.staffNoShowTitle;
  static String get noShowBody => texts.staffNoShowBody;
  static String get noShowReason => texts.staffNoShowReason;
  static String get noShowDone => texts.staffNoShowDone;
  static String get notSeen => texts.staffNotSeen;
  static String get notSeenTitle => texts.staffNotSeenTitle;
  static String get notSeenBody => texts.staffNotSeenBody;
  static String get notSeenReason => texts.staffNotSeenReason;
  static String get notSeenDone => texts.staffNotSeenDone;

  static Map<PresenceVerificationMethod, String> get verification => {
    PresenceVerificationMethod.idCard: texts.staffVerificationIdCard,
    PresenceVerificationMethod.passport: texts.staffVerificationPassport,
    PresenceVerificationMethod.hospitalRecord: texts.staffVerificationHospitalRecord,
  };

  static String get overviewTitle => texts.staffOverviewTitle;
  static String get noStaffHospital => texts.staffNoStaffHospital;
  static String get noStaffHospitalHint => texts.staffNoStaffHospitalHint;
  static String get lockedTitle => texts.staffLockedTitle;
  static String get lockedHint => texts.staffLockedHint;
}
