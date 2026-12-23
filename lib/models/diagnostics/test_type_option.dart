import '../../constants/texts/test_texts.dart';
import '../ui/search_option.dart';
import 'test_type.dart';

/// A test in the picker. It keeps the whole test, because the last step shows its preparation.
class TestTypeOption extends SearchOption {
  TestTypeOption(this.type) : super(id: type.id, label: type.name, detail: TestTexts.kinds[type.kind]);

  final TestType type;
}
