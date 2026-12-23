import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/permission_codes.dart';
import '../../dtos/common/page_request.dart';
import '../../dtos/pharmacy/cancel_prescription_request.dart';
import '../../models/common/page_result.dart';
import '../../models/common/paged_items.dart';
import '../../models/pharmacy/prescription.dart';
import '../../utilities/http/refused_change.dart';
import '../care/staff_paged_controller.dart';
import '../core/service_providers.dart';

/// The prescriptions of one visit, newest first, as its care team sees them.
class VisitPrescriptionsController extends StaffPagedController<Prescription> {
  VisitPrescriptionsController(this.sessionId);

  final String sessionId;

  @override
  String get permission => PermissionCodes.clinicalHistoryWrite;

  @override
  Future<PageResult<Prescription>> fetch(String hospitalId, PageRequest request) =>
      ref.read(prescriptionServiceProvider).forSession(hospitalId, sessionId, request);

  /// Shows a prescription just issued, once even when a reload already brought it. The last row makes room for it while
  /// more pages wait, so the next page neither repeats nor skips one.
  void prepend(Prescription issued) {
    final current = state.value;
    if (current == null) return ref.invalidateSelf();
    if (current.items.any((p) => p.id == issued.id)) return;
    final kept = current.hasNext ? current.items.take(current.items.length - 1) : current.items;
    state = AsyncData(current.copyWith(items: [issued, ...kept]));
  }

  /// A refusal means it moved on at the pharmacy, so the list is loaded again.
  Future<void> cancel(String prescriptionId, String reason) async {
    final hospitalId = readHospitalId();
    if (hospitalId == null) return;
    final cancelled = await reloadingWhenRefused(
      () => ref
          .read(prescriptionServiceProvider)
          .cancel(hospitalId, prescriptionId, CancelPrescriptionRequest(reason: reason)),
      _reload,
    );
    if (!ref.mounted || readHospitalId() != hospitalId) return;
    final current = state.value;
    if (current == null) return;
    state = AsyncData(current.copyWith(items: [for (final p in current.items) p.id == cancelled.id ? cancelled : p]));
  }

  /// A failed load keeps what is shown.
  Future<void> _reload() async {
    if (!ref.mounted) return;
    ref.invalidateSelf();
    await future.then<void>((_) {}, onError: (_) {});
  }
}

final visitPrescriptionsProvider = AsyncNotifierProvider.autoDispose
    .family<VisitPrescriptionsController, PagedItems<Prescription>, String>(VisitPrescriptionsController.new);
