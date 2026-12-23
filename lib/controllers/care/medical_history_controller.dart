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

  Future<void> add(CreateMedicalHistoryRequest request) => record(
    (hospitalId) => ref.read(clinicalHistoryServiceProvider).recordMedical(hospitalId, patientId, request),
  );
}

final medicalHistoryProvider = AsyncNotifierProvider.autoDispose
    .family<MedicalHistoryController, PagedItems<MedicalHistoryEntry>, String>(MedicalHistoryController.new);
