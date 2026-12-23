import '../../config/endpoints.dart';
import '../../constants/permission_codes.dart';
import '../../dtos/care/create_family_history_request.dart';
import '../../dtos/care/create_medical_history_request.dart';
import '../../dtos/common/page_request.dart';
import '../../models/care/family_history_entry.dart';
import '../../models/care/medical_history_entry.dart';
import '../../models/common/page_result.dart';
import '../api/api_client.dart';

/// A patient's medical and family history at a Hospital, newest first.
class ClinicalHistoryService {
  ClinicalHistoryService(this._api);

  final ApiClient _api;

  Future<PageResult<MedicalHistoryEntry>> medical(String hospitalId, String patientId, PageRequest request) async =>
      PageResult.fromJson(
        await _api.get(Endpoints.medicalHistory(hospitalId, patientId), query: request.toQuery()),
        MedicalHistoryEntry.fromJson,
      );

  Future<PageResult<FamilyHistoryEntry>> family(String hospitalId, String patientId, PageRequest request) async =>
      PageResult.fromJson(
        await _api.get(Endpoints.familyHistory(hospitalId, patientId), query: request.toQuery()),
        FamilyHistoryEntry.fromJson,
      );

  Future<MedicalHistoryEntry> recordMedical(
    String hospitalId,
    String patientId,
    CreateMedicalHistoryRequest request, {
    required String requestKey,
  }) async => MedicalHistoryEntry.fromJson(
    await _api.post(
      Endpoints.medicalHistory(hospitalId, patientId),
      body: request.toJson(),
      headers: {PermissionCodes.idempotencyHeader: requestKey},
    ),
  );

  Future<FamilyHistoryEntry> recordFamily(
    String hospitalId,
    String patientId,
    CreateFamilyHistoryRequest request, {
    required String requestKey,
  }) async => FamilyHistoryEntry.fromJson(
    await _api.post(
      Endpoints.familyHistory(hospitalId, patientId),
      body: request.toJson(),
      headers: {PermissionCodes.idempotencyHeader: requestKey},
    ),
  );
}
