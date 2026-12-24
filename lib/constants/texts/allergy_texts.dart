import '../../utilities/text/isolate.dart';
import '../../l10n/texts.dart';
import '../../enums/care/allergy_kind.dart';
import '../../enums/care/allergy_severity.dart';
import '../../models/care/allergy.dart';

/// Text of allergies: on the visit, in the prescribe form and for the patient.
class AllergyTexts {
  const AllergyTexts._();

  static String get title => texts.allergyTitle;
  static String get noneKnown => texts.allergyNoneKnown;
  static String get notAsked => texts.allergyNotAsked;
  static String get notAskedMine => texts.allergyNotAskedMine;
  static String get loadFailed => texts.allergyLoadFailed;
  static String recorded(Iterable<Allergy> active) => texts.allergyRecorded(_labels(active));
  static String confirmedBy(String name, String day) => texts.allergyConfirmedBy(isolate(name), isolate(day));
  static String recordedBy(String name, String day) => texts.allergyRecordedBy(isolate(name), isolate(day));

  static String get add => texts.allergyAdd;
  static String get added => texts.allergyAdded;
  static String get kind => texts.allergyKind;
  static Map<AllergyKind, String> get kinds => {
    AllergyKind.ingredient: texts.allergyKindsIngredient,
    AllergyKind.group: texts.allergyKindsGroup,
    AllergyKind.written: texts.allergyKindsWritten,
  };
  static Map<AllergyKind, String> get choose => {
    AllergyKind.ingredient: texts.allergyChooseIngredient,
    AllergyKind.group: texts.allergyChooseGroup,
  };
  static String get name => texts.allergyName;
  static String get writtenHint => texts.allergyWrittenHint;
  static String get reaction => texts.allergyReaction;
  static String get severity => texts.allergySeverity;
  static Map<AllergySeverity, String> get severities => {
    AllergySeverity.mild: texts.allergySeveritiesMild,
    AllergySeverity.moderate: texts.allergySeveritiesModerate,
    AllergySeverity.severe: texts.allergySeveritiesSevere,
    AllergySeverity.unknown: texts.allergySeveritiesUnknown,
  };

  static String get close => texts.allergyClose;
  static String get closeHint => texts.allergyCloseHint;
  static String get reason => texts.allergyReason;
  static String get closed => texts.allergyClosed;
  static String get closedDone => texts.allergyClosedDone;
  static String closedBy(String name, String day) => texts.allergyClosedBy(isolate(name), isolate(day));
  static String closeReason(String reason) => texts.allergyCloseReason(isolate(reason));

  static String get confirmNone => texts.allergyConfirmNone;
  static String get confirmNoneHint => texts.allergyConfirmNoneHint;
  static String get confirmedNone => texts.allergyConfirmedNone;

  static String match(Iterable<Allergy> allergies) => texts.allergyMatch(_labels(allergies));
  static String related(Iterable<Allergy> allergies) => texts.allergyRelated(_labels(allergies));
  static String get noIngredients => texts.allergyNoIngredients;
  static String get notCheckedNotAsked => texts.allergyNotCheckedNotAsked;

  /// Names the [written] allergies, which can't be compared, so "no match" never seems to cover them.
  static String noMatch(Iterable<Allergy> written) =>
      written.isEmpty ? texts.allergyNoMatch : texts.allergyNoMatch2(_names(written));
  static String get checkFailed => texts.allergyCheckFailed;
  static String get whyNeeded => texts.allergyWhyNeeded;
  static String get whyNeededHint => texts.allergyWhyNeededHint;
  static String get reasonOutdated => texts.allergyReasonOutdated;
  static String get reasonKeep => texts.allergyReasonKeep;
  static String prescribedAnyway(String reason) => texts.allergyPrescribedAnyway(isolate(reason));

  static String get checking => texts.allergyChecking;
  static String get cannotCheck => texts.allergyCannotCheck;
  static String get reasonNeeded => texts.allergyReasonNeeded;

  /// "Rash · Severe".
  static String effect(Allergy allergy) => [?allergy.reaction, severities[allergy.severity]!].join(' · ');

  /// "Penicillins (Rash, severe) · Latex (mild)".
  static String _labels(Iterable<Allergy> allergies) => allergies
      .map((a) => '${isolate(a.name)} (${[?a.reaction, severities[a.severity]!.toLowerCase()].join(listSeparator)})')
      .join(' · ');

  static String _names(Iterable<Allergy> allergies) => allergies.map((a) => a.name).join(listSeparator);
}
