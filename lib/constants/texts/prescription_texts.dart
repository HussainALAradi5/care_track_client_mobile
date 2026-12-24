import '../../utilities/text/isolate.dart';
import '../../l10n/texts.dart';
import '../../enums/pharmacy/medicine_form.dart';
import '../../enums/pharmacy/prescription_status.dart';
import '../../utilities/pharmacy/amount_format.dart';
import '../prescription_rules.dart';

/// Text of prescriptions: the doctor's part of the visit and the patient's own screens.
class PrescriptionTexts {
  const PrescriptionTexts._();

  static String get title => texts.prescriptionTitle;
  static String get one => texts.prescriptionOne;
  static String get visitNotFinished => texts.prescriptionVisitNotFinished;
  static String get nothingPrescribed => texts.prescriptionNothingPrescribed;

  static String get prescribe => texts.prescriptionPrescribe;
  static String medicineNumber(int number) => texts.prescriptionMedicineNumber(number);
  static String get medicine => texts.prescriptionMedicine;
  static String get chooseMedicine => texts.prescriptionChooseMedicine;
  static String get alreadyOnList => texts.prescriptionAlreadyOnList;
  static String get dose => texts.prescriptionDose;
  static String get route => texts.prescriptionRoute;
  static String get frequency => texts.prescriptionFrequency;
  static String get days => texts.prescriptionDays;
  static String get daysRule => texts.prescriptionDaysRule(PrescriptionRules.maxDays);
  static String get amount => texts.prescriptionAmount;
  static String get amountRule => texts.prescriptionAmountRule;
  static String get addMedicine => texts.prescriptionAddMedicine;
  static String get removeMedicine => texts.prescriptionRemoveMedicine;
  static String get checkList => texts.prescriptionCheckList;
  static String get confirmTitle => texts.prescriptionConfirmTitle;
  static String get confirmHint => texts.prescriptionConfirmHint;
  static String get change => texts.prescriptionChange;
  static String get prescribed => texts.prescriptionPrescribed;
  static String get prescribedWithPaper => texts.prescriptionPrescribedWithPaper;
  static String get printOnWebsite => texts.prescriptionPrintOnWebsite;
  static String get semiControlledNote => texts.prescriptionSemiControlledNote;
  static String get birthDateNeeded => texts.prescriptionBirthDateNeeded;
  static String get controlledRefused => texts.prescriptionControlledRefused;
  static String get alreadySaved => texts.prescriptionAlreadySaved;

  static String get cancel => texts.prescriptionCancel;
  static String get cancelTitle => texts.prescriptionCancelTitle;
  static String get cancelHint => texts.prescriptionCancelHint;
  static String get reason => texts.prescriptionReason;
  static String get cancelled => texts.prescriptionCancelled;
  static String cancelReason(String reason) => texts.prescriptionCancelReason(isolate(reason));

  static String get mySubtitle => texts.prescriptionMySubtitle;
  static String get noPrescriptions => texts.prescriptionNoPrescriptions;
  static String get openMine => texts.prescriptionOpenMine;
  static String get doctor => texts.prescriptionDoctor;
  static String get hospital => texts.prescriptionHospital;
  static String get date => texts.prescriptionDate;
  static String get medicines => texts.prescriptionMedicines;

  /// "Amoxicillin 500 mg". Hospitals often write the strength in the name too; then it is not repeated. Whole words
  /// are compared, so "Dolex 1500 mg" with strength "500 mg" still shows both.
  static String named(String name, String strength) {
    String words(String text) => ' ${text.trim().toLowerCase()} ';
    return words(name).contains(words(strength)) ? name : '$name $strength';
  }

  static String instructions(String dose, String route, String frequency) =>
      [dose, route, frequency].map(isolate).join(' · ');
  static String duration(int days) => texts.prescriptionDuration(days);
  static String supply(int days, num amount) =>
      '${duration(days)} · ${texts.prescriptionAmount}: ${formatAmount(amount)}';
  static String collected(num collected, num left) =>
      texts.prescriptionCollected(formatAmount(collected), formatAmount(left));

  /// What the patient should do now; a status without a line needs nothing from them.
  static Map<PrescriptionStatus, String> get patientHints => {
    PrescriptionStatus.issued: texts.prescriptionPatientHintsIssued,
    PrescriptionStatus.partiallyCollected: texts.prescriptionPatientHintsPartiallyCollected,
    PrescriptionStatus.cancelled: texts.prescriptionPatientHintsCancelled,
  };

  /// Instead of the lines above while something semi-controlled is left to collect.
  static String get semiControlledHint => texts.prescriptionSemiControlledHint;
  static String collectNow(num amount) =>
      amount == 0 ? texts.prescriptionAmount2 : texts.prescriptionAmount3(formatAmount(amount));
  static String restOn(String day) => texts.prescriptionRestOn(isolate(day));

  static Map<MedicineForm, String> get forms => {
    MedicineForm.tablet: texts.prescriptionFormsTablet,
    MedicineForm.capsule: texts.prescriptionFormsCapsule,
    MedicineForm.liquid: texts.prescriptionFormsLiquid,
    MedicineForm.injection: texts.prescriptionFormsInjection,
    MedicineForm.cream: texts.prescriptionFormsCream,
    MedicineForm.inhaler: texts.prescriptionFormsInhaler,
    MedicineForm.patch: texts.prescriptionFormsPatch,
    MedicineForm.other: texts.prescriptionFormsOther,
  };
}
