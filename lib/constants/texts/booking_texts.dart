import '../../l10n/texts.dart';
import '../../utilities/text/isolate.dart';

class BookingTexts {
  const BookingTexts._();

  static String get wizardTitle => texts.bookingWizardTitle;
  static String get stepHospital => texts.bookingStepHospital;
  static String get stepClinician => texts.bookingStepClinician;
  static String get stepTime => texts.bookingStepTime;
  static String get stepReview => texts.bookingStepReview;
  static List<String> get steps => [stepHospital, stepClinician, stepTime, stepReview];
  static String get noHospitals => texts.bookingNoHospitals;
  static String get noHospitalsHint => texts.bookingNoHospitalsHint;
  static String get otherHospital => texts.bookingOtherHospital;
  static String get noPrice => texts.bookingNoPrice;
  static String get searchDoctor => texts.bookingSearchDoctor;
  static String get yourDoctor => texts.bookingYourDoctor;
  static String get noDoctors => texts.bookingNoDoctors;
  static String get noDoctorsHint => texts.bookingNoDoctorsHint;
  static String get noDoctorMatch => texts.bookingNoDoctorMatch;
  static String get noDoctorMatchHint => texts.bookingNoDoctorMatchHint;
  static String get closedDay => texts.bookingClosedDay;
  static String get yourChoice => texts.bookingYourChoice;
  static String get taken => texts.bookingTaken;
  static String get offShift => texts.bookingOffShift;
  static String get price => texts.bookingPrice;
  static String closed(String reason) => texts.bookingClosed(isolate(reason));
  static String goInstead(String hospital) => texts.bookingGoInstead(isolate(hospital));
  static String zoneNote(String zone) => texts.bookingZoneNote(isolate(zone));
  static String get duration => texts.bookingDuration;
  static String minutes(int m) => texts.bookingMinutes(m);
  static String get reviewNote => texts.bookingReviewNote;
  static String get submit => texts.bookingSubmit;
  static String get submitted => texts.bookingSubmitted;
  static String get listTitle => texts.bookingListTitle;
  static String get emptyList => texts.bookingEmptyList;
  static String get emptyListHint => texts.bookingEmptyListHint;
  static String get bookNow => texts.bookingBookNow;
  static String get withdraw => texts.bookingWithdraw;
  static String get cancelTitle => texts.bookingCancelTitle;
  static String get cancelBody => texts.bookingCancelBody;
  static String get cancelled => texts.bookingCancelled;
  static String get rejectedBecause => texts.bookingRejectedBecause;
  static String get back => texts.bookingBack;
  static String get next => texts.bookingNext;
}
