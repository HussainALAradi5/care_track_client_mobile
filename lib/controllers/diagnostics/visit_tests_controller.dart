import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/permission_codes.dart';
import '../../constants/texts/common_texts.dart';
import '../../dtos/common/page_request.dart';
import '../../dtos/diagnostics/cancel_test_request.dart';
import '../../models/common/page_result.dart';
import '../../models/common/paged_items.dart';
import '../../models/common/user_facing_error.dart';
import '../../models/diagnostics/test_order.dart';
import '../../utilities/http/refused_change.dart';
import '../care/staff_paged_controller.dart';
import '../core/service_providers.dart';

/// The tests of one visit with their results, newest first, as its care team sees them.
class VisitTestsController extends StaffPagedController<TestOrder> {
  VisitTestsController(this.sessionId);

  final String sessionId;

  @override
  String get permission => PermissionCodes.clinicalHistoryWrite;

  @override
  Future<PageResult<TestOrder>> fetch(String hospitalId, PageRequest request) =>
      ref.read(testOrderServiceProvider).forSession(hospitalId, sessionId, request);

  /// Shows the tests just ordered, each once even when a reload already brought it, then reads the list again. If that
  /// fails they still show.
  void addOrdered(List<TestOrder> ordered) {
    final current = state.value;
    if (current != null) {
      final ids = {for (final o in ordered) o.id};
      state = AsyncData(current.copyWith(items: [...ordered, ...current.items.where((o) => !ids.contains(o.id))]));
    }
    ref.invalidateSelf();
  }

  /// A refusal means the laboratory or imaging already started it, so the list is loaded again.
  Future<void> cancel(String orderId, String reason) async {
    final hospitalId = readHospitalId();
    if (hospitalId == null) throw const UserFacingError(CommonTexts.genericError);
    final cancelled = await reloadingWhenRefused(
      () => ref.read(testOrderServiceProvider).cancel(hospitalId, orderId, CancelTestRequest(reason: reason)),
      reload,
    );
    if (!ref.mounted || readHospitalId() != hospitalId) return;
    final current = state.value;
    if (current == null) return;
    state = AsyncData(current.copyWith(items: [for (final o in current.items) o.id == cancelled.id ? cancelled : o]));
  }

  /// A failed load keeps what is shown.
  Future<void> reload() async {
    if (!ref.mounted) return;
    ref.invalidateSelf();
    await future.then<void>((_) {}, onError: (_) {});
  }
}

final visitTestsProvider = AsyncNotifierProvider.autoDispose
    .family<VisitTestsController, PagedItems<TestOrder>, String>(VisitTestsController.new);
