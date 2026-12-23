/// The server's limits on ordering and reviewing tests.
class TestRules {
  const TestRules._();

  static const maxTests = 20;
  static const questionMax = 500;
  static const cancelReasonMax = 500;
  static const reviewNoteMax = 2000;
}
