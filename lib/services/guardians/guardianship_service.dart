import '../../config/endpoints.dart';
import '../../models/guardians/patient_contacts.dart';
import '../../models/guardians/visit_hiding.dart';
import '../api/api_client.dart';

/// What staff who care for a patient see of the guardians. The reception's list is on the website only.
class GuardianshipService {
  GuardianshipService(this._api);

  final ApiClient _api;

  Future<PatientContacts> contacts(String hospitalId, String patientId) async =>
      PatientContacts.fromJson(await _api.get(Endpoints.patientContacts(hospitalId, patientId)));

  Future<VisitHiding> hiding(String hospitalId, String appointmentId) async =>
      VisitHiding.fromJson(await _api.get(Endpoints.visitHiding(hospitalId, appointmentId)));

  Future<void> hide(String hospitalId, String appointmentId, String reason) =>
      _api.post(Endpoints.visitHiding(hospitalId, appointmentId), body: {'reason': reason});

  Future<void> show(String hospitalId, String appointmentId) =>
      _api.delete(Endpoints.visitHiding(hospitalId, appointmentId));
}
