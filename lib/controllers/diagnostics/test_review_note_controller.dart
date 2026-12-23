import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth/auth_controller.dart';

/// The note typed for the patient but not sent yet, by test. It is clinical text, so it lives in memory only: it
/// survives closing the sheet, and goes when the result is reviewed, the person signs out or the app closes.
class TestReviewNoteController extends Notifier<String> {
  TestReviewNoteController(this.orderId);

  final String orderId;

  @override
  String build() {
    // The container's own subscription hears a sign-out even while no sheet is open to read this note.
    final signIn = ref.container.listen(signedInUserIdProvider, (_, _) => clear());
    ref.onDispose(signIn.close);
    return '';
  }

  void set(String value) => state = value;
  void clear() => state = '';
}

final testReviewNoteProvider = NotifierProvider.family<TestReviewNoteController, String, String>(
  TestReviewNoteController.new,
);
