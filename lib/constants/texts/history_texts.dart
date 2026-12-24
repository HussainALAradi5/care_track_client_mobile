import '../../utilities/text/isolate.dart';
import '../../l10n/texts.dart';
import '../../enums/care/family_relative_type.dart';
import '../../enums/care/history_kind.dart';

/// Text of the patient's medical and family history.
class HistoryTexts {
  const HistoryTexts._();

  static String get section => texts.historySection;
  static String get open => texts.historyOpen;
  static String get empty => texts.historyEmpty;
  static String get add => texts.historyAdd;
  static String get added => texts.historyAdded;
  static String get kind => texts.historyKind;
  static String get condition => texts.historyCondition;
  static String get description => texts.historyDescription;
  static String get status => texts.historyStatus;
  static String get onset => texts.historyOnset;
  static String get noOnset => texts.historyNoOnset;
  static String get relative => texts.historyRelative;
  static String since(String day) => texts.historySince(isolate(day));
  static String recorded(String day) => texts.historyRecorded(isolate(day));
  static String reported(String day) => texts.historyReported(isolate(day));

  static Map<HistoryKind, String> get kinds => {
    HistoryKind.medical: texts.historyKindsMedical,
    HistoryKind.family: texts.historyKindsFamily,
  };
  static Map<HistoryKind, String> get headings => {
    HistoryKind.medical: texts.historyHeadingsMedical,
    HistoryKind.family: texts.historyHeadingsFamily,
  };
  static Map<FamilyRelativeType, String> get relatives => {
    FamilyRelativeType.parent: texts.historyRelativesParent,
    FamilyRelativeType.sibling: texts.historyRelativesSibling,
    FamilyRelativeType.child: texts.historyRelativesChild,
    FamilyRelativeType.grandparent: texts.historyRelativesGrandparent,
    FamilyRelativeType.other: texts.historyRelativesOther,
  };
}
