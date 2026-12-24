import '../../utilities/text/isolate.dart';
import '../../l10n/texts.dart';

/// Text of My family, of acting for a child, and of the check before somebody uses the app for their own care.
class FamilyTexts {
  const FamilyTexts._();

  static String get title => texts.familyTitle;
  static String get subtitle => texts.familySubtitle;
  static String forPerson(String name) => texts.familyForPerson(isolate(name));
  static String get me => texts.familyMe;
  static String get whoTitle => texts.familyWhoTitle;
  static String actingFor(String name, String age) => texts.familyActingFor(isolate(name), isolate(age));
  static String get backToMe => texts.familyBackToMe;
  static String careOf(String name) => texts.familyCareOf(isolate(name));
  static String get childrenTitle => texts.familyChildrenTitle;
  static String get add => texts.familyAdd;
  static String get addHospital => texts.familyAddHospital;
  static String get open => texts.familyOpen;
  static String get openNow => texts.familyOpenNow;
  static String get stop => texts.familyStop;
  static String get withdraw => texts.familyWithdraw;
  static String get stopTitle => texts.familyStopTitle;
  static String stopMessage(String name, String hospital) => texts.familyStopMessage(isolate(name), isolate(hospital));
  static String get withdrawTitle => texts.familyWithdrawTitle;
  static String withdrawMessage(String name) => texts.familyWithdrawMessage(isolate(name));
  static String get stopped => texts.familyStopped;
  static String get emptyTitle => texts.familyEmptyTitle;
  static String get emptyHint => texts.familyEmptyHint;
  static String waiting(String hospital) => texts.familyWaiting(isolate(hospital));
  static String askHospital(String hospital) => texts.familyAskHospital(isolate(hospital));
  static String until(String day) => texts.familyUntil(isolate(day));
  static String get accessEnded => texts.familyAccessEnded;
  static String get noHospitalHint => texts.familyNoHospitalHint;

  static String get addLead => texts.familyAddLead;
  static String hospitalTitle(String name) => texts.familyHospitalTitle(isolate(name));
  static String get childName => texts.familyChildName;
  static String get childNameHint => texts.familyChildNameHint;
  static String get birthDate => texts.familyBirthDate;
  static String get gender => texts.familyGender;
  static String get relationship => texts.familyRelationship;
  static String get hospital => texts.familyHospital;
  static String get hospitalPlaceholder => texts.familyHospitalPlaceholder;
  static String get send => texts.familySend;
  static String sent(String hospital) => texts.familySent(isolate(hospital));

  static String get kinTitle => texts.familyKinTitle;
  static String get kinLeadMe => texts.familyKinLeadMe;
  static String kinLeadChild(String name) => texts.familyKinLeadChild(isolate(name));
  static String get kinName => texts.familyKinName;
  static String get kinRelationship => texts.familyKinRelationship;
  static String get kinRelationshipHint => texts.familyKinRelationshipHint;
  static String get kinPhone => texts.familyKinPhone;
  static String get kinPhoneHint => texts.familyKinPhoneHint;
  static String get kinPhoneInvalid => texts.familyKinPhoneInvalid;
  static String get save => texts.familySave;
  static String get saved => texts.familySaved;

  static String get birthTitle => texts.familyBirthTitle;
  static String get birthLead => texts.familyBirthLead;
  static String get birthChoose => texts.familyBirthChoose;
  static String get birthSave => texts.familyBirthSave;
  static String get birthConfirmTitle => texts.familyBirthConfirmTitle;
  static String birthConfirmMessage(String day) => texts.familyBirthConfirmMessage(isolate(day));
  static String get birthConfirm => texts.familyBirthConfirm;
  static String get birthChange => texts.familyBirthChange;
  static String get underAgeTitle => texts.familyUnderAgeTitle;
  static String underAgeLead(int age) => texts.familyUnderAgeLead(age);
  static String get underAgeSignUp => texts.familyUnderAgeSignUp;
}
