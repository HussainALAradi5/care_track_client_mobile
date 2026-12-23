import '../../constants/test_rules.dart';
import 'test_order_draft_item.dart';

/// Tests being ordered: the list, the question they should answer, and the one key every try of sending it carries.
class TestOrderDraft {
  const TestOrderDraft({required this.requestKey, this.items = const [], this.question = '', this.keySpent = false});

  final String requestKey;
  final List<TestOrderDraftItem> items;
  final String question;

  /// The server already saved other content under [requestKey], so this draft can never be sent.
  final bool keySpent;

  bool get isComplete => items.isNotEmpty && question.trim().isNotEmpty;
  bool get canAdd => items.length < TestRules.maxTests;

  TestOrderDraft copyWith({List<TestOrderDraftItem>? items, String? question, bool? keySpent}) => TestOrderDraft(
    requestKey: requestKey,
    items: items ?? this.items,
    question: question ?? this.question,
    keySpent: keySpent ?? this.keySpent,
  );
}
