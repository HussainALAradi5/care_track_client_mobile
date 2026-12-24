import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/diagnostics/review_note.dart';
import '../auth/auth_controller.dart';

/// The note typed for the patient but not sent yet, by test. It is clinical text, so it lives in memory only: it
/// survives closing the sheet, and goes when the result is reviewed, the person signs out or the app closes.
class TestReviewNoteController extends Notifier<ReviewNote> {
  TestReviewNoteController(this.orderId);

  final String orderId;

  @override
  ReviewNote build() {
    // The container's own subscription hears a sign-out even while no sheet is open to read this note.
    final signIn = ref.container.listen(signedInUserIdProvider, (_, _) => clear());
    ref.onDispose(signIn.close);
    return const ReviewNote();
  }

  /// [shown] is the version on screen; a note belongs to the one it was started for.
  void write(String text, {required int? shown}) =>
      state = ReviewNote(text: text, version: state.text.trim().isEmpty ? shown : state.version);

  /// The doctor read [version] and keeps the note for it.
  void readAgain(int? version) => state = ReviewNote(text: state.text, version: version);

  void clear() => state = const ReviewNote();
}

final testReviewNoteProvider = NotifierProvider.family<TestReviewNoteController, ReviewNote, String>(
  TestReviewNoteController.new,
);
