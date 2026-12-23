import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../dtos/care/create_family_history_request.dart';
import '../../dtos/common/page_request.dart';
import '../../models/care/family_history_entry.dart';
import '../../models/common/page_result.dart';
import '../../models/common/paged_items.dart';
import '../core/service_providers.dart';
import 'history_controller.dart';

/// The conditions in the patient's family.
class FamilyHistoryController extends HistoryController<FamilyHistoryEntry> {
  FamilyHistoryController(super.patientId);

  @override
  Future<PageResult<FamilyHistoryEntry>> fetch(String hospitalId, PageRequest request) =>
      ref.read(clinicalHistoryServiceProvider).family(hospitalId, patientId, request);

  Future<void> add(CreateFamilyHistoryRequest request) => record(
    (hospitalId) => ref.read(clinicalHistoryServiceProvider).recordFamily(hospitalId, patientId, request),
  );
}

final familyHistoryProvider = AsyncNotifierProvider.autoDispose
    .family<FamilyHistoryController, PagedItems<FamilyHistoryEntry>, String>(FamilyHistoryController.new);
