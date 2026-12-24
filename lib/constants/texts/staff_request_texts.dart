import '../../utilities/text/isolate.dart';
import '../../l10n/texts.dart';
import '../../enums/workforce/staff_request_type.dart';

/// Text of the My requests screen.
class StaffRequestTexts {
  const StaffRequestTexts._();

  static String get nav => texts.staffRequestNav;
  static String get title => texts.staffRequestTitle;
  static String get subtitle => texts.staffRequestSubtitle;
  static String get newRequest => texts.staffRequestNewRequest;
  static String get type => texts.staffRequestType;
  static String get details => texts.staffRequestDetails;
  static String get detailsHint => texts.staffRequestDetailsHint;
  static String get send => texts.staffRequestSend;
  static String get sent => texts.staffRequestSent;
  static String get empty => texts.staffRequestEmpty;
  static String get emptyHint => texts.staffRequestEmptyHint;
  static String get cancel => texts.staffRequestCancel;
  static String get cancelTitle => texts.staffRequestCancelTitle;
  static String get cancelBody => texts.staffRequestCancelBody;
  static String get cancelled => texts.staffRequestCancelled;
  static String raised(String when) => texts.staffRequestRaised(isolate(when));
  static String decidedBy(String name) => texts.staffRequestDecidedBy(isolate(name));

  static String get navHr => texts.staffRequestNavHr;
  static String get hrTitle => texts.staffRequestHrTitle;
  static String get hrSubtitle => texts.staffRequestHrSubtitle;
  static String get hrEmpty => texts.staffRequestHrEmpty;
  static String get hrEmptyHint => texts.staffRequestHrEmptyHint;
  static String get all => texts.staffRequestAll;
  static String get approve => texts.staffRequestApprove;
  static String get reject => texts.staffRequestReject;
  static String approved(String name) => texts.staffRequestApproved(isolate(name));
  static String rejected(String name) => texts.staffRequestRejected(isolate(name));
  static String get rejectTitle => texts.staffRequestRejectTitle;
  static String rejectMessage(String name, String type) =>
      texts.staffRequestRejectMessage(isolate(name), isolate(type));
  static String get rejectReason => texts.staffRequestRejectReason;

  static Map<StaffRequestType, String> get types => {
    StaffRequestType.employmentLetter: texts.staffRequestTypesEmploymentLetter,
    StaffRequestType.salaryCertificate: texts.staffRequestTypesSalaryCertificate,
    StaffRequestType.dataCorrection: texts.staffRequestTypesDataCorrection,
    StaffRequestType.general: texts.staffRequestTypesGeneral,
  };
}
