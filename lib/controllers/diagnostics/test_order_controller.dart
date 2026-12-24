import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/error_codes.dart';
import '../../constants/texts/common_texts.dart';
import '../../constants/texts/test_texts.dart';
import '../../dtos/diagnostics/review_result_request.dart';
import '../../models/common/user_facing_error.dart';
import '../../models/diagnostics/test_order.dart';
import '../../utilities/http/error_message.dart';
import '../../utilities/http/refused_change.dart';
import '../core/service_providers.dart';
import 'test_review_note_controller.dart';
import 'tests_to_review_controller.dart';
import 'visit_tests_controller.dart';
import '../ui/language_controller.dart';

/// A test at its Hospital, so one Hospital's test never shows while another is selected.
typedef TestOrderKey = ({String hospitalId, String orderId});

/// One test as the care team reads it, and its review.
class TestOrderController extends AsyncNotifier<TestOrder> {
  TestOrderController(this.key);

  final TestOrderKey key;

  @override
  Future<TestOrder> build() {
    // Names come in the language of the app.
    ref.watch(languageProvider);
    return ref.read(testOrderServiceProvider).byId(key.hospitalId, key.orderId);
  }

  /// [read] is the test with the version the doctor has in front of them. A refusal loads the latest, so they see what
  /// changed before the next try.
  Future<void> review(TestOrder read, String note) async {
    final version = read.latest?.version;
    if (version == null) throw UserFacingError(CommonTexts.genericError);
    final notes = ref.read(testReviewNoteProvider(key.orderId).notifier);
    final request = ReviewResultRequest(version: version, note: note);
    final reviewed = await reloadingWhenRefused(() => _send(request), () async {
      _refreshLists(read.sessionId);
      await _reload();
    });
    notes.clear();
    if (!ref.mounted) return;
    state = AsyncData(reviewed);
    _refreshLists(read.sessionId);
  }

  /// Elsewhere this code is about any change; here it can only be a corrected result.
  Future<TestOrder> _send(ReviewResultRequest request) async {
    try {
      return await ref.read(testOrderServiceProvider).review(key.hospitalId, key.orderId, request);
    } catch (error) {
      if (apiErrorCodeOf(error) != ErrorCodes.versionConflict) rethrow;
      throw UserFacingError(TestTexts.correctedMeanwhile);
    }
  }

  void _refreshLists(String sessionId) {
    if (!ref.mounted) return;
    ref.invalidate(testsToReviewProvider);
    ref.invalidate(visitTestsProvider(sessionId));
  }

  /// A failed load keeps what is shown.
  Future<void> _reload() async {
    if (!ref.mounted) return;
    ref.invalidateSelf();
    await future.then<void>((_) {}, onError: (_) {});
  }
}

final testOrderProvider = AsyncNotifierProvider.autoDispose.family<TestOrderController, TestOrder, TestOrderKey>(
  TestOrderController.new,
);
