import '../../enums/care/family_relative_type.dart';
import '../../enums/care/history_kind.dart';

/// Text of the patient's medical and family history.
class HistoryTexts {
  const HistoryTexts._();

  static const section = 'History';
  static const open = 'Open history';
  static const empty = 'No history recorded yet';
  static const add = 'Add to history';
  static const added = 'Added to the history.';
  static const kind = 'Whose history?';
  static const condition = 'Condition';
  static const description = 'Details (optional)';
  static const status = 'Status';
  static const onset = 'Since (optional)';
  static const noOnset = 'Not known';
  static const relative = 'Relative';
  static String since(String day) => 'Since $day';
  static String recorded(String day) => 'Recorded $day';
  static String reported(String day) => 'Reported $day';

  static const kinds = {HistoryKind.medical: 'Patient', HistoryKind.family: 'Family'};
  static const headings = {HistoryKind.medical: 'Medical history', HistoryKind.family: 'Family history'};
  static const relatives = {
    FamilyRelativeType.parent: 'Parent',
    FamilyRelativeType.sibling: 'Sibling',
    FamilyRelativeType.child: 'Child',
    FamilyRelativeType.grandparent: 'Grandparent',
    FamilyRelativeType.other: 'Other relative',
  };
}
