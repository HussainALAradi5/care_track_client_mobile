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

  @override
  String idOf(FamilyHistoryEntry entry) => entry.id;

  /// [requestKey] is the same for every try with the same content, so an entry whose answer was lost is saved once.
  Future<void> add(CreateFamilyHistoryRequest request, {required String requestKey}) => record(
    (hospitalId) =>
        ref.read(clinicalHistoryServiceProvider).recordFamily(hospitalId, patientId, request, requestKey: requestKey),
  );
}

final familyHistoryProvider = AsyncNotifierProvider.autoDispose
    .family<FamilyHistoryController, PagedItems<FamilyHistoryEntry>, String>(FamilyHistoryController.new);
