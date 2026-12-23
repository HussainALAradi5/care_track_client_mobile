import '../../enums/care/allergy_kind.dart';
import '../../enums/care/allergy_severity.dart';
import '../../models/care/allergy.dart';

/// Text of allergies: on the visit, in the prescribe form and for the patient.
class AllergyTexts {
  const AllergyTexts._();

  static const title = 'Allergies';
  static const noneKnown = 'No known allergies';
  static const notAsked = 'Nobody has asked about allergies';
  static const notAskedMine = 'Tell your doctor or nurse about any allergy.';
  static const loadFailed = 'Allergies could not be loaded';
  static String recorded(Iterable<Allergy> active) => 'Allergies: ${_labels(active)}';
  static String confirmedBy(String name, String day) => 'Asked by $name on $day';
  static String recordedBy(String name, String day) => 'Recorded by $name on $day';

  static const add = 'Add allergy';
  static const added = 'Allergy recorded.';
  static const kind = 'What is it?';
  static const kinds = {
    AllergyKind.ingredient: 'Medicine ingredient',
    AllergyKind.group: 'Group of ingredients',
    AllergyKind.written: 'Not a medicine',
  };
  static const choose = {AllergyKind.ingredient: 'Choose an ingredient', AllergyKind.group: 'Choose a group'};
  static const name = 'Name';
  static const writtenHint = "A written name, such as latex, can't be compared with medicines.";
  static const reaction = 'Reaction (optional)';
  static const severity = 'Severity';
  static const severities = {
    AllergySeverity.mild: 'Mild',
    AllergySeverity.moderate: 'Moderate',
    AllergySeverity.severe: 'Severe',
    AllergySeverity.unknown: 'Severity unknown',
  };

  static const close = 'Close allergy';
  static const closeHint = 'For an allergy that was wrong or is over. It stops blocking medicines and stays readable.';
  static const reason = 'Reason';
  static const closed = 'Closed';
  static const closedDone = 'Allergy closed.';
  static String closedBy(String name, String day) => 'Closed by $name on $day';
  static String closeReason(String reason) => 'Reason: $reason';

  static const confirmNone = 'Confirm no known allergies';
  static const confirmNoneHint =
      'Only when the patient was asked and knows of none. Your name is saved with the answer.';
  static const confirmedNone = 'No known allergies confirmed.';

  static String match(Iterable<Allergy> allergies) => 'Allergy: ${_labels(allergies)}';
  static String related(Iterable<Allergy> allergies) => 'Related to an allergy: ${_labels(allergies)}';
  static const noIngredients = 'Not checked: this medicine has no ingredients yet';
  static const notCheckedNotAsked = 'Not checked: nobody has asked this patient about allergies';

  /// Names the [written] allergies, which can't be compared, so "no match" never seems to cover them.
  static String noMatch(Iterable<Allergy> written) =>
      written.isEmpty ? 'Matches no recorded allergy' : 'No match found, but not compared: ${_names(written)}';
  static const checkFailed = 'This medicine could not be checked';
  static const whyNeeded = 'Why is this medicine still needed?';
  static const whyNeededHint = 'The pharmacist sees this too.';
  static const reasonOutdated = 'You wrote this before another allergy was recorded. Read the allergies again.';
  static const reasonKeep = 'Reason still applies';
  static String prescribedAnyway(String reason) => 'Prescribed despite an allergy: $reason';

  static const checking = 'Allergies are being checked. You can prescribe after that.';
  static const cannotCheck = "Allergies can't be checked now, so nothing can be prescribed.";
  static const reasonNeeded = 'Write why each medicine that matches an allergy is still needed, or change it.';

  /// "Rash · Severe".
  static String effect(Allergy allergy) => [?allergy.reaction, severities[allergy.severity]!].join(' · ');

  /// "Penicillins (Rash, severe) · Latex (mild)".
  static String _labels(Iterable<Allergy> allergies) => allergies
      .map((a) => '${a.name} (${[?a.reaction, severities[a.severity]!.toLowerCase()].join(', ')})')
      .join(' · ');

  static String _names(Iterable<Allergy> allergies) => allergies.map((a) => a.name).join(', ');
}
