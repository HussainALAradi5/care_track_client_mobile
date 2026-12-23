import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth/auth_controller.dart';

/// The summary typed but not sent yet, by appointment. It is clinical text, so it lives in memory only: it survives
/// closing the sheet or the screen, and goes when the visit is finished, the person signs out or the app closes.
class VisitSummaryDraftController extends Notifier<String> {
  VisitSummaryDraftController(this.appointmentId);

  final String appointmentId;

  @override
  String build() {
    // Not ref.watch: while the sheet is closed nobody reads this draft, and an unread provider sleeps through a
    // sign-out. The container's own subscription does not.
    final signIn = ref.container.listen(signedInUserIdProvider, (_, _) => clear());
    ref.onDispose(signIn.close);
    return '';
  }

  void set(String value) => state = value;
  void clear() => state = '';
}

final visitSummaryDraftProvider = NotifierProvider.family<VisitSummaryDraftController, String, String>(
  VisitSummaryDraftController.new,
);
