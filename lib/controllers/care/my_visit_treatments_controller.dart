import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../dtos/common/page_request.dart';
import '../../models/care/session_treatment.dart';
import '../../models/common/page_result.dart';
import '../../models/common/paged_items.dart';
import '../core/service_providers.dart';
import 'hospital_paged_controller.dart';

/// The treatments of one of the patient's own visits, oldest first.
class MyVisitTreatmentsController extends HospitalPagedController<SessionTreatment> {
  MyVisitTreatmentsController(this.sessionId);

  final String sessionId;

  @override
  Future<PageResult<SessionTreatment>> fetch(String hospitalId, PageRequest request) =>
      ref.read(visitServiceProvider).treatments(hospitalId, sessionId, request);
}

final myVisitTreatmentsProvider = AsyncNotifierProvider.autoDispose
    .family<MyVisitTreatmentsController, PagedItems<SessionTreatment>, String>(MyVisitTreatmentsController.new);
