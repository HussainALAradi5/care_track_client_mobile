import '../../utilities/text/isolate.dart';
import '../../l10n/texts.dart';

/// Text of the My leave and Leave requests screens.
class LeaveTexts {
  const LeaveTexts._();

  static String get nav => texts.leaveNav;
  static String get navRequests => texts.leaveNavRequests;
  static String get title => texts.leaveTitle;
  static String get subtitle => texts.leaveSubtitle;
  static String get notEmployed => texts.leaveNotEmployed;
  static String get noTypes => texts.leaveNoTypes;
  static String allowed(int days) => texts.leaveAllowed(days);
  static String get noLimit => texts.leaveNoLimit;
  static String taken(int days) => texts.leaveTaken(days);
  static String waiting(int days) => texts.leaveWaiting(days);
  static String left(int days) => texts.leaveLeft(days);
  static String get paid => texts.leavePaid;
  static String get unpaid => texts.leaveUnpaid;
  static String get askTitle => texts.leaveAskTitle;
  static String get type => texts.leaveType;
  static String get start => texts.leaveStart;
  static String get end => texts.leaveEnd;
  static String get reason => texts.leaveReason;
  static String get chooseDay => texts.leaveChooseDay;
  static String days(int days) => texts.leaveDays(days);
  static String get tooLong => texts.leaveTooLong;
  static String get oneYear => texts.leaveOneYear;
  static String notEnough(int left) => texts.leaveNotEnough(left);
  static String get ask => texts.leaveAsk;
  static String get asked => texts.leaveAsked;
  static String sickNoteAttached(String hospital, String doctor) =>
      texts.leaveSickNoteAttached(isolate(hospital), isolate(doctor));
  static String get sickNoteHint => texts.leaveSickNoteHint;
  static String get removeSickNote => texts.leaveRemoveSickNote;
  static String get mineTitle => texts.leaveMineTitle;
  static String get noRequests => texts.leaveNoRequests;
  static String get toDecideTitle => texts.leaveToDecideTitle;
  static String get toDecideLead => texts.leaveToDecideLead;

  static String get approve => texts.leaveApprove;
  static String get reject => texts.leaveReject;
  static String get cancel => texts.leaveCancel;
  static String approved(String name) => texts.leaveApproved(isolate(name));
  static String rejected(String name) => texts.leaveRejected(isolate(name));
  static String get cancelled => texts.leaveCancelled;
  static String get rejectTitle => texts.leaveRejectTitle;
  static String rejectMessage(String name, String days) => texts.leaveRejectMessage(isolate(name), isolate(days));
  static String get rejectReason => texts.leaveRejectReason;
  static String get cancelTitle => texts.leaveCancelTitle;
  static String cancelMessage(String days) => texts.leaveCancelMessage(isolate(days));
  static String decidedBy(String name) => texts.leaveDecidedBy(isolate(name));
  static String sickNote(String hospital, String doctor) => texts.leaveSickNote(isolate(hospital), isolate(doctor));

  static String get requestsTitle => texts.leaveRequestsTitle;
  static String get requestsSubtitle => texts.leaveRequestsSubtitle;
  static String get status => texts.leaveStatus;
  static String get all => texts.leaveAll;
  static String get requestsEmpty => texts.leaveRequestsEmpty;
  static String get requestsEmptyHint => texts.leaveRequestsEmptyHint;
}
