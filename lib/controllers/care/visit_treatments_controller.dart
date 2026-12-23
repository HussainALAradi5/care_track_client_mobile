import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/permission_codes.dart';
import '../../dtos/common/page_request.dart';
import '../../models/care/session_treatment.dart';
import '../../models/common/page_result.dart';
import '../../models/common/paged_items.dart';
import '../core/service_providers.dart';
import 'staff_paged_controller.dart';

/// The treatments of one visit, oldest first, as its clinicians see them.
class VisitTreatmentsController extends StaffPagedController<SessionTreatment> {
  VisitTreatmentsController(this.sessionId);

  final String sessionId;

  @override
  String get permission => PermissionCodes.clinicalHistoryWrite;

  @override
  Future<PageResult<SessionTreatment>> fetch(String hospitalId, PageRequest request) =>
      ref.read(visitServiceProvider).treatments(hospitalId, sessionId, request);

  /// Shows a treatment just recorded, unless a reload already did; with more pages to load it comes with the last one.
  void append(SessionTreatment treatment) {
    final current = state.value;
    if (current == null) return ref.invalidateSelf();
    if (current.hasNext || current.items.any((t) => t.id == treatment.id)) return;
    state = AsyncData(current.copyWith(items: [...current.items, treatment]));
  }
}

final visitTreatmentsProvider = AsyncNotifierProvider.autoDispose
    .family<VisitTreatmentsController, PagedItems<SessionTreatment>, String>(VisitTreatmentsController.new);
