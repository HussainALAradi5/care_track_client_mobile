import '../../enums/care/cancellation_asked_by.dart';
import '../../l10n/texts.dart';
import '../../utilities/text/isolate.dart';

class AppointmentTexts {
  const AppointmentTexts._();

  static String get listTitle => texts.appointmentListTitle;
  static String get empty => texts.appointmentEmpty;
  static String get emptyHint => texts.appointmentEmptyHint;
  static String get cancel => texts.appointmentCancel;
  static String get cancelTitle => texts.appointmentCancelTitle;
  static String get cancelBody => texts.appointmentCancelBody;
  static String get cancelConfirm => texts.appointmentCancelConfirm;
  static String get cancelReason => texts.appointmentCancelReason;
  static String get cancelled => texts.appointmentCancelled;
  static String cancelledByStaff(CancellationAskedBy asker, String reason) => switch (asker) {
    CancellationAskedBy.hospital => texts.appointmentCancelledByStaff(isolate(reason)),
    CancellationAskedBy.patient => texts.appointmentCancelledAsAsked(isolate(reason)),
  };
  static String closedByHospital(String reason) => texts.appointmentClosedByHospital(isolate(reason));
  static String get bookAgain => texts.appointmentBookAgain;
  static String get cancelWindow => texts.appointmentCancelWindow;
  static String get cancelWindowClosed => texts.appointmentCancelWindowClosed;
  static String get stepRequested => texts.appointmentStepRequested;
  static String get stepConfirmed => texts.appointmentStepConfirmed;
  static String get stepCheckedIn => texts.appointmentStepCheckedIn;
  static String get stepCompleted => texts.appointmentStepCompleted;
  static String get stepCancelled => texts.appointmentStepCancelled;
  static String get stepMissed => texts.appointmentStepMissed;
  static String get stepNotSeen => texts.appointmentStepNotSeen;
}
