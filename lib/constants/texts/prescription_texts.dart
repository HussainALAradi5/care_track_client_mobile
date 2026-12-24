import '../../enums/pharmacy/medicine_form.dart';
import '../../enums/pharmacy/prescription_status.dart';
import '../../utilities/pharmacy/amount_format.dart';
import '../prescription_rules.dart';

/// Text of prescriptions: the doctor's part of the visit and the patient's own screens.
class PrescriptionTexts {
  const PrescriptionTexts._();

  static const title = 'Prescriptions';
  static const one = 'Prescription';
  static const visitNotFinished = 'You can prescribe once the visit is finished.';
  static const nothingPrescribed = 'Nothing prescribed yet';

  static const prescribe = 'Prescribe';
  static String medicineNumber(int number) => 'Medicine $number';
  static const medicine = 'Medicine';
  static const chooseMedicine = 'Choose a medicine';
  static const alreadyOnList = 'This medicine is already on the prescription.';
  static const dose = 'Dose';
  static const route = 'How to take it';
  static const frequency = 'How often';
  static const days = 'Days';
  static const daysRule = 'From 1 to ${PrescriptionRules.maxDays}';
  static const amount = 'Amount';
  static const amountRule = 'More than 0, up to 3 decimals';
  static const addMedicine = 'Add medicine';
  static const removeMedicine = 'Remove this medicine';
  static const checkList = 'Check the list';
  static const confirmTitle = 'Check and confirm';
  static const confirmHint = 'The patient is notified when you prescribe.';
  static const change = 'Change the list';
  static const prescribed = 'Prescription saved. The patient was notified.';
  static const prescribedWithPaper =
      'Prescription saved. The patient was notified. Print the page to sign from the CareTrack website.';
  static const printOnWebsite = 'Print the page to sign from the CareTrack website.';
  static const semiControlledNote =
      'Given for at most one month at a time. The patient needs their ID card and the signed paper.';
  static const birthDateNeeded = 'A semi-controlled medicine needs the date of birth. Ask the reception to add it.';
  static const controlledRefused = "Prescribe this medicine on the Ministry of Health's own form.";
  static const alreadySaved = 'This was already saved. Check the list.';

  static const cancel = 'Cancel prescription';
  static const cancelTitle = 'Cancel this prescription';
  static const cancelHint = 'The patient is told not to collect it. This cannot be undone.';
  static const reason = 'Reason';
  static const cancelled = 'Prescription cancelled.';
  static String cancelReason(String reason) => 'Reason: $reason';

  static const mySubtitle = 'What was prescribed, how to take it and what is left to collect.';
  static const noPrescriptions = 'No prescriptions yet';
  static const openMine = 'Open prescriptions';
  static const doctor = 'Doctor';
  static const hospital = 'Hospital';
  static const date = 'Date';
  static const medicines = 'Medicines';

  /// "Amoxicillin 500 mg". Hospitals often write the strength in the name too; then it is not repeated. Whole words
  /// are compared, so "Dolex 1500 mg" with strength "500 mg" still shows both.
  static String named(String name, String strength) {
    String words(String text) => ' ${text.trim().toLowerCase()} ';
    return words(name).contains(words(strength)) ? name : '$name $strength';
  }

  static String instructions(String dose, String route, String frequency) => '$dose · $route · $frequency';
  static String supply(int days, num amount) =>
      'For $days ${days == 1 ? 'day' : 'days'} · Amount: ${formatAmount(amount)}';
  static String collected(num collected, num left) =>
      'Collected: ${formatAmount(collected)} · Left: ${formatAmount(left)}';

  /// What the patient should do now; a status without a line needs nothing from them.
  static const patientHints = {
    PrescriptionStatus.issued: 'Ready to collect at a pharmacy of the hospital. Bring your ID.',
    PrescriptionStatus.partiallyCollected:
        'Some medicine is left to collect at a pharmacy of the hospital. Bring your ID.',
    PrescriptionStatus.cancelled: 'Cancelled by your doctor. Do not collect it.',
  };

  /// Instead of the lines above while something semi-controlled is left to collect.
  static const semiControlledHint =
      'Collect it at a pharmacy of the hospital. Bring your ID card and the signed paper from your doctor.';
  static String collectNow(num amount) =>
      amount == 0 ? 'Nothing today' : '${formatAmount(amount)} can be collected now';
  static String restOn(String day) => 'The rest from $day';

  static const forms = {
    MedicineForm.tablet: 'Tablet',
    MedicineForm.capsule: 'Capsule',
    MedicineForm.liquid: 'Liquid',
    MedicineForm.injection: 'Injection',
    MedicineForm.cream: 'Cream',
    MedicineForm.inhaler: 'Inhaler',
    MedicineForm.patch: 'Patch',
    MedicineForm.other: 'Other',
  };
}
