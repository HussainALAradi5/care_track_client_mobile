import 'package:care_track_client_mobile/constants/permission_codes.dart';
import 'package:dio/dio.dart';

import 'api_harness.dart';
import 'prescription_json.dart';

const visitPath = '/hospitals/h1/appointments/a1';
const sessionPath = '$visitPath/session';
const roomsPath = '/hospitals/h1/clinicians/me/room-coverages/today';
const checkInPath = '/hospitals/h1/room-coverages/rc1/check-in';
const checkOutPath = '/hospitals/h1/room-coverages/rc1/check-out';
const treatmentsPath = '/hospitals/h1/sessions/s1/treatments';
const completePath = '/hospitals/h1/sessions/s1/complete';
const handoverPath = '/hospitals/h1/sessions/s1/handover';
const candidatesPath = '/hospitals/h1/sessions/s1/handover-candidates';
const typesPath = '/hospitals/h1/treatment-types';
const prescriptionsPath = '/hospitals/h1/sessions/s1/prescriptions';
const cancelPrescriptionPath = '/hospitals/h1/prescriptions/rx1/cancel';
const medicinesPath = '/hospitals/h1/medicines';
const medicalPath = '/hospitals/h1/patients/p1/medical-history';
const familyPath = '/hospitals/h1/patients/p1/family-history';

/// Inside the visit and the room's planned time.
final visitNow = DateTime.utc(2026, 11, 5, 9, 5);

const doctorPermissions = {
  PermissionCodes.clinicalHistoryWrite,
  PermissionCodes.sessionStart,
  PermissionCodes.sessionComplete,
  PermissionCodes.sessionHandover,
  PermissionCodes.sessionTreatmentRecord,
};

/// The same doctor where the hospital lets doctors prescribe.
const prescriberPermissions = {...doctorPermissions, PermissionCodes.prescriptionIssue};

Map<String, dynamic> appointmentJson({String status = 'CHECKED_IN', int version = 3}) => {
  'id': 'a1',
  'code': 'APT-1',
  'bookingId': 'b1',
  'hospitalId': 'h1',
  'hospitalName': 'Dev Hospital',
  'patientId': 'p1',
  'clinicianId': 'u2',
  'patientName': 'Rana Patient',
  'clinicianName': 'Dana Doctor',
  'clinicianType': 'DOCTOR',
  'roomName': 'Room 1',
  'roomSource': 'PLANNED',
  'startsAt': '2026-11-05T09:00:00Z',
  'endsAt': '2026-11-05T09:30:00Z',
  'cancellationDeadlineAt': '2026-11-04T09:00:00Z',
  'createdAt': '2026-11-01T09:00:00Z',
  'status': status,
  'version': version,
};

/// ClinicalSessionDto as the server sends it.
Map<String, dynamic> sessionJson({
  String status = 'IN_PROGRESS',
  int version = 0,
  String clinicianId = 'u2',
  String clinicianName = 'Dana Doctor',
  String? summary,
}) => {
  'id': 's1',
  'code': 'CS-1',
  'appointmentId': 'a1',
  'hospitalId': 'h1',
  'patientId': 'p1',
  'responsibleClinicianId': clinicianId,
  'roomId': 'r1',
  'status': status,
  'isAbsent': false,
  'startedAt': '2026-11-05T09:05:00Z',
  'completedAt': status == 'COMPLETED' ? '2026-11-05T09:25:00Z' : null,
  'summary': summary,
  'documentedByUserId': status == 'COMPLETED' ? clinicianId : null,
  'version': version,
  'roomName': 'Room 1',
  'responsibleClinicianName': clinicianName,
  'patientName': 'Rana Patient',
};

/// MyRoomCoverageDto as the server sends it.
Map<String, dynamic> roomJson({String status = 'PLANNED', bool clockedIn = true}) => {
  'id': 'rc1',
  'roomId': 'r1',
  'roomName': 'Room 1',
  'shiftId': 'sh1',
  'startsAt': '2026-11-05T08:00:00Z',
  'endsAt': '2026-11-05T12:00:00Z',
  'status': status,
  'checkedInAt': status == 'PLANNED' ? null : '2026-11-05T08:55:00Z',
  'clockedIn': clockedIn,
};

/// SessionTreatmentDto as the server sends it.
Map<String, dynamic> treatmentJson({String id = 't1', String description = 'Cleaned the wound'}) => {
  'id': id,
  'code': 'ST-1',
  'hospitalId': 'h1',
  'sessionId': 's1',
  'treatmentTypeId': 'tt1',
  'roomId': 'r1',
  'roomCoverageId': 'rc1',
  'shiftId': 'sh1',
  'performedByUserId': 'u2',
  'documentedByUserId': 'u2',
  'performedAt': '2026-11-05T09:10:00Z',
  'description': description,
  'outcome': 'Healing well',
  'treatmentTypeName': 'Wound care',
  'performedByName': 'Dana Doctor',
};

Map<String, dynamic> treatmentTypeJson() => {
  'id': 'tt1',
  'code': 'WC',
  'name': 'Wound care',
  'hospitalId': 'h1',
  'category': 'PROCEDURE',
  'description': null,
  'durationMinutes': 20,
  'status': 'ACTIVE',
};

Map<String, dynamic> medicalJson({String id = 'm1', String condition = 'Asthma'}) => {
  'id': id,
  'code': 'MH-1',
  'hospitalId': 'h1',
  'patientId': 'p1',
  'authorId': 'u2',
  'condition': condition,
  'description': 'Since childhood',
  'onsetDate': '2001-03-04',
  'status': 'ACTIVE',
  'createdAt': '2026-10-01T09:00:00Z',
};

Map<String, dynamic> familyJson() => {
  'id': 'f1',
  'code': 'FH-1',
  'hospitalId': 'h1',
  'patientId': 'p1',
  'authorId': 'u2',
  'relativeType': 'PARENT',
  'condition': 'Diabetes',
  'description': null,
  'reportedAt': '2026-10-02T09:00:00Z',
  'createdAt': '2026-10-02T09:00:00Z',
};

/// The server's memory of one visit. [refuse] answers a "METHOD path" with a failure; [offline] fails every call.
class VisitServer {
  VisitServer({this.appointment, this.session, List<Map<String, dynamic>>? rooms}) : rooms = rooms ?? [roomJson()];

  Object? appointment;
  Map<String, dynamic>? session;
  List<Map<String, dynamic>> rooms;
  List<Map<String, dynamic>> candidates = [];
  final treatments = <Map<String, dynamic>>[];
  List<Map<String, dynamic>> prescriptions = [];
  final refuse = <String, Failure>{};
  bool offline = false;

  Object? answer(RequestOptions r) {
    if (offline) throw DioException(requestOptions: r, type: DioExceptionType.connectionError);
    final refused = refuse['${r.method} ${r.path}'];
    if (refused != null) return refused;
    final posting = r.method == 'POST';
    return switch (r.path) {
      visitPath => appointment ?? appointmentJson(),
      sessionPath when posting => session = sessionJson(),
      sessionPath => session ?? const Failure(404, 'SESSION_NOT_FOUND'),
      roomsPath => rooms,
      checkInPath => (rooms = [roomJson(status: 'CHECKED_IN')]).first,
      checkOutPath => (rooms = [roomJson(status: 'CHECKED_OUT')]).first,
      treatmentsPath when posting => _record(r.data as Map<String, dynamic>),
      treatmentsPath => pageOf(treatments),
      completePath => session = sessionJson(
        status: 'COMPLETED',
        version: 1,
        summary: (r.data as Map<String, dynamic>)['summary'] as String,
      ),
      handoverPath => session = sessionJson(clinicianId: 'u9', clinicianName: 'Omar Next', version: 1),
      candidatesPath => candidates,
      typesPath => pageOf([treatmentTypeJson()]),
      prescriptionsPath when posting => _prescribe(r.data as Map<String, dynamic>),
      prescriptionsPath => pageOf(prescriptions),
      cancelPrescriptionPath => (prescriptions = [
        prescriptionJson(status: 'CANCELLED', cancelReason: (r.data as Map<String, dynamic>)['reason'] as String),
      ]).first,
      medicinesPath => pageOf([medicineJson(), medicineJson(id: 'med2', name: 'Ibuprofen', strength: '400 mg')]),
      medicalPath when posting => medicalJson(id: 'm2', condition: (r.data as Map)['condition'] as String),
      medicalPath => pageOf([medicalJson()]),
      familyPath => pageOf([familyJson()]),
      _ => pageOf(const []),
    };
  }

  Map<String, dynamic> _prescribe(Map<String, dynamic> body) {
    final issued = prescriptionJson(
      items: [
        for (final item in body['items'] as List)
          prescriptionItemJson(id: 'i-${(item as Map)['medicineId']}', quantity: item['quantity'] as num),
      ],
    );
    prescriptions = [issued, ...prescriptions];
    return issued;
  }

  Map<String, dynamic> _record(Map<String, dynamic> body) {
    final added = treatmentJson(description: body['description'] as String);
    treatments.add(added);
    return added;
  }
}
