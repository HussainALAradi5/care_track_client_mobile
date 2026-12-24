import '../../constants/prescription_rules.dart';
import 'prescription_draft_item.dart';

/// A prescription being written: its medicines, and the one key every try of sending it carries.
class PrescriptionDraft {
  const PrescriptionDraft({required this.requestKey, required this.items, this.keySpent = false});

  final String requestKey;
  final List<PrescriptionDraftItem> items;

  /// The server already saved other content under [requestKey], so this draft can never be sent.
  final bool keySpent;

  bool get isComplete => items.every((item) => item.isComplete);
  bool get needsPaper => items.any((item) => item.isSemiControlled);
  bool get canAdd => items.length < PrescriptionRules.maxMedicines;
  bool get canRemove => items.length > 1;

  /// Without the reasons of medicines that no longer match: one the doctor can't see any more must not be sent.
  PrescriptionDraft keepingReasons(bool Function(PrescriptionDraftItem item) isMatch) =>
      copyWith(items: [for (final item in items) isMatch(item) ? item : item.copyWith(allergyReason: '')]);

  PrescriptionDraft copyWith({List<PrescriptionDraftItem>? items, bool? keySpent}) =>
      PrescriptionDraft(requestKey: requestKey, items: items ?? this.items, keySpent: keySpent ?? this.keySpent);
}
