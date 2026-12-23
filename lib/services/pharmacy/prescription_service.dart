import '../../config/endpoints.dart';
import '../../constants/permission_codes.dart';
import '../../dtos/common/page_request.dart';
import '../../dtos/pharmacy/cancel_prescription_request.dart';
import '../../dtos/pharmacy/create_prescription_request.dart';
import '../../models/common/page_result.dart';
import '../../models/pharmacy/medicine.dart';
import '../../models/pharmacy/prescription.dart';
import '../api/api_client.dart';

/// Prescriptions: a visit's for its care team, the patient's own, and the medicines a doctor can prescribe.
class PrescriptionService {
  PrescriptionService(this._api);

  final ApiClient _api;

  /// Newest first.
  Future<PageResult<Prescription>> forSession(String hospitalId, String sessionId, PageRequest request) async =>
      PageResult.fromJson(
        await _api.get(Endpoints.sessionPrescriptions(hospitalId, sessionId), query: request.toQuery()),
        Prescription.fromJson,
      );

  Future<Prescription> issue(
    String hospitalId,
    String sessionId,
    CreatePrescriptionRequest request, {
    required String requestKey,
  }) async => Prescription.fromJson(
    await _api.post(
      Endpoints.sessionPrescriptions(hospitalId, sessionId),
      body: request.toJson(),
      headers: {PermissionCodes.idempotencyHeader: requestKey},
    ),
  );

  Future<Prescription> cancel(String hospitalId, String prescriptionId, CancelPrescriptionRequest request) async =>
      Prescription.fromJson(
        await _api.post(Endpoints.cancelPrescription(hospitalId, prescriptionId), body: request.toJson()),
      );

  /// The hospital's medicines; the request's filters are `q` and `status`.
  Future<PageResult<Medicine>> medicines(String hospitalId, PageRequest request) async =>
      PageResult.fromJson(await _api.get(Endpoints.medicines(hospitalId), query: request.toQuery()), Medicine.fromJson);

  /// The patient's own from every hospital, newest first.
  Future<PageResult<Prescription>> mine(PageRequest request) async =>
      PageResult.fromJson(await _api.get(Endpoints.myPrescriptions, query: request.toQuery()), Prescription.fromJson);

  Future<Prescription> mineById(String prescriptionId) async =>
      Prescription.fromJson(await _api.get(Endpoints.myPrescription(prescriptionId)));
}
