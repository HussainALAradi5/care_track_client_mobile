import '../../config/endpoints.dart';
import '../../constants/permission_codes.dart';
import '../../dtos/care/close_allergy_request.dart';
import '../../dtos/care/create_allergy_request.dart';
import '../../dtos/common/page_request.dart';
import '../../models/care/allergy.dart';
import '../../models/care/allergy_overview.dart';
import '../../models/care/medicine_allergy.dart';
import '../../models/common/page_result.dart';
import '../../models/pharmacy/ingredient.dart';
import '../../models/pharmacy/ingredient_group.dart';
import '../api/api_client.dart';

/// A patient's allergies at a Hospital, and medicines compared with them.
class AllergyService {
  AllergyService(this._api);

  final ApiClient _api;

  /// The patient's own holds the active ones only.
  Future<AllergyOverview> overview(String hospitalId, String patientId) async =>
      AllergyOverview.fromJson(await _api.get(Endpoints.allergies(hospitalId, patientId)));

  Future<Allergy> record(
    String hospitalId,
    String patientId,
    CreateAllergyRequest request, {
    required String requestKey,
  }) async => Allergy.fromJson(
    await _api.post(
      Endpoints.allergies(hospitalId, patientId),
      body: request.toJson(),
      headers: {PermissionCodes.idempotencyHeader: requestKey},
    ),
  );

  Future<AllergyOverview> confirmNone(String hospitalId, String patientId) async =>
      AllergyOverview.fromJson(await _api.post(Endpoints.noKnownAllergies(hospitalId, patientId)));

  Future<Allergy> close(String hospitalId, String patientId, String allergyId, CloseAllergyRequest request) async =>
      Allergy.fromJson(
        await _api.post(Endpoints.closeAllergy(hospitalId, patientId, allergyId), body: request.toJson()),
      );

  Future<MedicineAllergy> check(String hospitalId, String sessionId, String medicineId) async {
    final results = await _api.postList(
      Endpoints.allergyCheck(hospitalId, sessionId),
      body: {
        'medicineIds': [medicineId],
      },
    );
    return results
        .map((r) => MedicineAllergy.fromJson(r as Map<String, dynamic>))
        .firstWhere((r) => r.medicineId == medicineId);
  }

  /// The request's filter is `q`, here and for [groups].
  Future<PageResult<Ingredient>> ingredients(String hospitalId, PageRequest request) async => PageResult.fromJson(
    await _api.get(Endpoints.ingredients(hospitalId), query: request.toQuery()),
    Ingredient.fromJson,
  );

  Future<PageResult<IngredientGroup>> groups(String hospitalId, PageRequest request) async => PageResult.fromJson(
    await _api.get(Endpoints.ingredientGroups(hospitalId), query: request.toQuery()),
    IngredientGroup.fromJson,
  );
}
