/// Text about a child and their guardians on the screens of staff who care for them.
class GuardianTexts {
  const GuardianTexts._();

  static String child(String age) => 'Child, $age';
  static const contacts = 'Whom to call';
  static const noGuardians = 'No guardian is confirmed at this hospital.';
  static const nextOfKin = 'Next of kin';
  static const noNextOfKin = 'No next of kin was named.';
  static const noPhone = 'no phone number';
  static const hide = 'Hide from guardians';
  static const hideTitle = 'Hide this visit from the guardians?';
  static const hideMessage =
      'They still see that there was an appointment, but not its summary, results, prescriptions or documents, '
      'and get no news about it. Allergies always stay visible, for the child’s safety. '
      'Only the care team sees the reason.';
  static const hideReason = 'Reason, for the care team only';
  static String hidden(String reason) => 'Hidden from the guardians: $reason';
  static const hiddenDone = 'The guardians no longer see what was written in this visit.';
  static const show = 'Show to guardians';
  static const showTitle = 'Show this visit to the guardians?';
  static const showMessage = 'They will see the visit and everything that belongs to it.';
  static const shown = 'The guardians see this visit again.';
  static const websiteOnly = 'Open the CareTrack website to check this request.';
}
