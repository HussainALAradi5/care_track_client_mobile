import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../dtos/care/create_medical_history_request.dart';
import '../../dtos/common/page_request.dart';
import '../../models/care/medical_history_entry.dart';
import '../../models/common/page_result.dart';
import '../../models/common/paged_items.dart';
import '../core/service_providers.dart';
import 'history_controller.dart';

/// The patient's own conditions.
class MedicalHistoryController extends HistoryController<MedicalHistoryEntry> {
  MedicalHistoryController(super.patientId);

  @override
  Future<PageResult<MedicalHistoryEntry>> fetch(String hospitalId, PageRequest request) =>
      ref.read(clinicalHistoryServiceProvider).medical(hospitalId, patientId, request);

  @override
  String idOf(MedicalHistoryEntry entry) => entry.id;

  /// [requestKey] is the same for every try with the same content, so an entry whose answer was lost is saved once.
  Future<void> add(CreateMedicalHistoryRequest request, {required String requestKey}) => record(
    (hospitalId) =>
        ref.read(clinicalHistoryServiceProvider).recordMedical(hospitalId, patientId, request, requestKey: requestKey),
  );
}

final medicalHistoryProvider = AsyncNotifierProvider.autoDispose
    .family<MedicalHistoryController, PagedItems<MedicalHistoryEntry>, String>(MedicalHistoryController.new);
