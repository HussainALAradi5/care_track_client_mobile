import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/error_codes.dart';
import '../../constants/texts/common_texts.dart';
import '../../constants/texts/test_texts.dart';
import '../../dtos/diagnostics/order_tests_request.dart';
import '../../enums/diagnostics/test_priority.dart';
import '../../models/common/user_facing_error.dart';
import '../../models/diagnostics/test_order.dart';
import '../../models/diagnostics/test_order_draft.dart';
import '../../models/diagnostics/test_order_draft_item.dart';
import '../../models/diagnostics/test_type.dart';
import '../../utilities/chat/client_key.dart';
import '../../utilities/http/error_message.dart';
import '../../utilities/http/refused_change.dart';
import '../auth/auth_controller.dart';
import '../care/visit_controller.dart';
import '../care/visit_hospital_provider.dart';
import '../core/service_providers.dart';
import 'visit_tests_controller.dart';

/// The tests chosen but not ordered yet, by appointment. They live in memory only: with their key they survive every
/// refusal and closing the form, and go once saved, at sign-out or when the app closes.
class TestOrderDraftController extends Notifier<TestOrderDraft> {
  TestOrderDraftController(this.appointmentId);

  final String appointmentId;

  @override
  TestOrderDraft build() {
    // The container's own subscription hears a sign-out even while no form is open to read this draft.
    final signIn = ref.container.listen(signedInUserIdProvider, (_, _) => clear());
    ref.onDispose(signIn.close);
    return _empty();
  }

  TestOrderDraft _empty() => TestOrderDraft(requestKey: generateClientKey());

  void clear() => state = _empty();

  /// False, changing nothing, when the test is already on the list.
  bool add(TestType type) {
    if (state.items.any((item) => item.type.id == type.id)) return false;
    final item = TestOrderDraftItem(type: type);
    if (state.canAdd) state = state.copyWith(items: [...state.items, item]);
    return true;
  }

  void remove(String typeId) => state = state.copyWith(items: [...state.items.where((i) => i.type.id != typeId)]);

  void setPriority(String typeId, TestPriority priority) => state = state.copyWith(
    items: [
      for (final i in state.items) i.type.id == typeId ? TestOrderDraftItem(type: i.type, priority: priority) : i,
    ],
  );

  void setQuestion(String question) => state = state.copyWith(question: question);

  /// Leaving the form keeps the draft, unless its key can never be used again.
  void leaveForm() {
    if (state.keySpent) clear();
  }

  /// Sends the list the doctor confirmed. Every try carries the draft's one key, so tests whose answer was lost are not
  /// ordered twice. A refusal loads the visit and its tests again.
  Future<void> send(TestOrderDraft confirmed) async {
    final hospitalId = ref.read(visitHospitalIdProvider);
    final session = ref.read(visitProvider(appointmentId)).value?.session;
    if (hospitalId == null || session == null) throw const UserFacingError(CommonTexts.genericError);
    final request = OrderTestsRequest(
      tests: [for (final item in confirmed.items) item.toRequest()],
      question: confirmed.question,
    );
    final ordered = await reloadingWhenRefused(
      () => _order(hospitalId, session.id, request, confirmed.requestKey),
      () async {
        if (!ref.mounted) return;
        ref.invalidate(visitTestsProvider(session.id));
        await ref.read(visitProvider(appointmentId).notifier).reload();
      },
    );
    if (!ref.mounted) return;
    clear();
    if (ref.read(visitHospitalIdProvider) == hospitalId) {
      ref.read(visitTestsProvider(session.id).notifier).addOrdered(ordered);
    }
  }

  /// Elsewhere these codes are about a booking someone else decided and a visit already finished.
  Future<List<TestOrder>> _order(String hospitalId, String sessionId, OrderTestsRequest request, String key) async {
    try {
      return await ref.read(testOrderServiceProvider).order(hospitalId, sessionId, request, requestKey: key);
    } catch (error) {
      switch (apiErrorCodeOf(error)) {
        case ErrorCodes.idempotencyConflict:
          if (ref.mounted && state.requestKey == key) state = state.copyWith(keySpent: true);
          throw const UserFacingError(TestTexts.alreadySaved);
        case ErrorCodes.sessionStateInvalid:
          throw const UserFacingError(TestTexts.visitNotReady);
        default:
          rethrow;
      }
    }
  }
}

final testOrderDraftProvider = NotifierProvider.family<TestOrderDraftController, TestOrderDraft, String>(
  TestOrderDraftController.new,
);
