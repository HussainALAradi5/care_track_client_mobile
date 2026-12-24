import 'package:care_track_client_mobile/constants/permission_codes.dart';
import 'package:dio/dio.dart';

import 'allergy_json.dart';
import 'api_harness.dart';
import 'family_json.dart';
import 'pictures.dart';
import 'prescription_json.dart';
import 'test_order_json.dart';

const visitPath = '/hospitals/h1/appointments/a1';
const sessionPath = '$visitPath/session';
const roomsPath = '/hospitals/h1/clinicians/me/room-coverages/today';
const checkInPath = '/hospitals/h1/room-coverages/rc1/check-in';
const checkOutPath = '/hospitals/h1/room-coverages/rc1/check-out';
const treatmentsPath = '/hospitals/h1/sessions/s1/treatments';
const completePath = '/hospitals/h1/sessions/s1/complete';
const handoverPath = '/hospitals/h1/sessions/s1/handover';
const candidatesPath = '/hospitals/h1/sessions/s1/handover-candidates';
const freeDoctorsPath = '/hospitals/h1/sessions/s1/takeover-candidates';
const takeoverPath = '/hospitals/h1/sessions/s1/takeover-request';
const askTakeoverPath = '/hospitals/h1/sessions/s1/takeover-requests';
const answerTakeoverPath = '/hospitals/h1/takeover-requests/tk1';
const typesPath = '/hospitals/h1/treatment-types';
const prescriptionsPath = '/hospitals/h1/sessions/s1/prescriptions';
const cancelPrescriptionPath = '/hospitals/h1/prescriptions/rx1/cancel';
const medicinesPath = '/hospitals/h1/medicines';
const testsPath = '/hospitals/h1/sessions/s1/test-orders';
const testPath = '/hospitals/h1/test-orders/to1';
const cancelTestPath = '$testPath/cancel';
const reviewTestPath = '$testPath/review';
const toReviewPath = '/hospitals/h1/test-orders/to-review';
const testTypesPath = '/hospitals/h1/test-types';
const contactsPath = '/hospitals/h1/patients/p1/contacts';
const hidingPath = '$visitPath/hide-from-guardians';
const medicalPath = '/hospitals/h1/patients/p1/medical-history';
const familyPath = '/hospitals/h1/patients/p1/family-history';
const allergiesPath = '/hospitals/h1/patients/p1/allergies';
const noneKnownPath = '$allergiesPath/none-known';
const closeAllergyPath = '$allergiesPath/al1/close';
const allergyCheckPath = '$prescriptionsPath/allergy-check';
const ingredientsPath = '/hospitals/h1/ingredients';
const ingredientGroupsPath = '/hospitals/h1/ingredient-groups';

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

/// The same doctor where the hospital lets doctors order tests.
const testDoctorPermissions = {...doctorPermissions, PermissionCodes.testOrder};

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

/// TakeoverRequestDto as the server sends it.
Map<String, dynamic> takeoverJson({String doctorId = 'u9', String doctorName = 'Omar Next'}) => {
  'id': 'tk1',
  'sessionId': 's1',
  'askedDoctorId': doctorId,
  'askedDoctorName': doctorName,
  'askedById': 'u7',
  'askedByName': 'Sara First',
  'reason': 'I feel ill',
  'status': 'WAITING',
  'askedAt': '2026-11-05T09:06:00Z',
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

  /// Doctors at work and free, and the request that waits for one of them.
  List<Map<String, dynamic>> freeDoctors = [];
  Map<String, dynamic>? takeover;
  final treatments = <Map<String, dynamic>>[];
  List<Map<String, dynamic>> prescriptions = [];
  List<Map<String, dynamic>> allergies = [];

  /// The visit's tests; the first is the one read and changed by its id.
  List<Map<String, dynamic>> tests = [];

  /// Whether somebody confirmed that no allergies are known.
  bool asked = true;

  /// The results that are not NO_MATCH, by medicine id.
  final checks = <String, Map<String, dynamic>>{};

  /// The next allergy or order of tests is saved, but its answer never arrives.
  bool loseAnswer = false;

  /// Saved orders of tests by their key; a second try gets the first answer.
  final _orders = <String, List<Map<String, dynamic>>>{};

  /// The next answer to a "METHOD path" waits for this.
  final hold = <String, Future<void>>{};
  final refuse = <String, Failure>{};
  List<Map<String, dynamic>> medicines = [
    medicineJson(),
    medicineJson(id: 'med2', name: 'Ibuprofen', strength: '400 mg'),
  ];
  bool offline = false;

  Map<String, Object?> contacts = adultContactsJson;
  String? hiddenBecause;

  Map<String, Object?> _hiding(RequestOptions r) {
    if (r.method == 'POST') hiddenBecause = (r.data as Map<String, dynamic>)['reason'] as String;
    if (r.method == 'DELETE') hiddenBecause = null;
    return {'hidden': hiddenBecause != null, 'reason': hiddenBecause, 'hiddenAt': null, 'canChange': true};
  }

  Object? answer(RequestOptions r) {
    final held = hold.remove('${r.method} ${r.path}');
    if (held != null) return held.then((_) => answer(r));
    if (offline) throw DioException(requestOptions: r, type: DioExceptionType.connectionError);
    final refused = refuse['${r.method} ${r.path}'];
    if (refused != null) return refused;
    final posting = r.method == 'POST';
    if (r.path.startsWith('$testPath/files/')) return onePixel;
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
      freeDoctorsPath => freeDoctors,
      takeoverPath => takeover ?? const Failure(404, 'TAKEOVER_NOT_FOUND'),
      askTakeoverPath => takeover = takeoverJson(),
      '$answerTakeoverPath/accept' => _takeOver(),
      '$answerTakeoverPath/decline' || '$answerTakeoverPath/withdraw' => _endTakeover(),
      typesPath => pageOf([treatmentTypeJson()]),
      prescriptionsPath when posting => _prescribe(r.data as Map<String, dynamic>),
      prescriptionsPath => pageOf(prescriptions),
      cancelPrescriptionPath => (prescriptions = [
        prescriptionJson(status: 'CANCELLED', cancelReason: (r.data as Map<String, dynamic>)['reason'] as String),
      ]).first,
      medicinesPath => pageOf(medicines),
      testsPath when posting => _order(r),
      testsPath => pageOf(tests),
      toReviewPath => pageOf([
        for (final test in tests)
          if (const {'WAITING_FOR_REVIEW', 'CORRECTING'}.contains(test['resultState'])) test,
      ]),
      testPath => tests.isEmpty ? const Failure(404, 'TEST_ORDER_NOT_FOUND') : tests.first,
      cancelTestPath => (tests = [
        testOrderJson(status: 'CANCELLED', closeReason: (r.data as Map<String, dynamic>)['reason'] as String),
      ]).first,
      reviewTestPath => (tests = [reviewedTestJson(note: (r.data as Map<String, dynamic>)['note'] as String?)]).first,
      testTypesPath => pageOf([
        testTypeJson(),
        testTypeJson(id: 'type2', name: 'Chest X-ray', kind: 'IMAGING', preparation: null),
      ]),
      medicalPath when posting => medicalJson(id: 'm2', condition: (r.data as Map)['condition'] as String),
      contactsPath => contacts,
      hidingPath => _hiding(r),
      medicalPath => pageOf([medicalJson()]),
      familyPath => pageOf([familyJson()]),
      allergiesPath when posting => _recordAllergy(r),
      allergiesPath => allergyOverviewJson(allergies, asked: asked),
      noneKnownPath => allergyOverviewJson(allergies, asked: asked = true),
      closeAllergyPath => _closeAllergy((r.data as Map<String, dynamic>)['reason'] as String),
      allergyCheckPath => [
        for (final id in (r.data as Map<String, dynamic>)['medicineIds'] as List)
          checks[id] ?? medicineAllergyJson(medicineId: id as String),
      ],
      ingredientsPath => pageOf([
        {'id': 'in1', 'name': 'Amoxicillin', 'groupId': 'g1', 'groupName': 'Penicillins'},
      ]),
      ingredientGroupsPath => pageOf([
        {'id': 'g1', 'name': 'Penicillins'},
      ]),
      _ => pageOf(const []),
    };
  }

  /// The signed-in doctor gets the visit and the room together.
  Map<String, dynamic> _takeOver() {
    takeover = null;
    rooms = [roomJson(status: 'CHECKED_IN')];
    return session = sessionJson(version: 1);
  }

  Map<String, dynamic> _endTakeover() {
    final ended = takeover!;
    takeover = null;
    return ended;
  }

  Map<String, dynamic> _recordAllergy(RequestOptions r) {
    final body = r.data as Map<String, dynamic>;
    final name = body['writtenName'] as String? ?? (body['groupId'] == null ? 'Amoxicillin' : 'Penicillins');
    final added = allergyJson(name: name, reaction: body['reaction'] as String?, severity: body['severity'] as String);
    allergies = [added];
    asked = false;
    if (loseAnswer) {
      loseAnswer = false;
      throw DioException(requestOptions: r, type: DioExceptionType.connectionError);
    }
    return added;
  }

  Map<String, dynamic> _closeAllergy(String reason) {
    asked = false;
    return (allergies = [allergyJson(closeReason: reason)]).first;
  }

  Map<String, dynamic> _prescribe(Map<String, dynamic> body) {
    final issued = prescriptionJson(
      items: [
        for (final item in body['items'] as List)
          prescriptionItemJson(
            id: 'i-${(item as Map)['medicineId']}',
            quantity: item['quantity'] as num,
            allergyReason: item['allergyReason'] as String?,
          ),
      ],
    );
    prescriptions = [issued, ...prescriptions];
    return issued;
  }

  List<Map<String, dynamic>> _order(RequestOptions r) {
    final body = r.data as Map<String, dynamic>;
    final key = r.headers['Idempotency-Key'] as String;
    if (_orders[key] case final saved?) return saved;
    final ordered = [
      for (final test in body['tests'] as List)
        testOrderJson(
          id: 'to-${(test as Map)['testTypeId']}',
          testName: test['testTypeId'] == 'type1' ? 'Blood sugar' : 'Chest X-ray',
          priority: test['priority'] as String,
          question: body['question'] as String,
        ),
    ];
    tests = [...ordered, ...tests];
    _orders[key] = ordered;
    if (loseAnswer) {
      loseAnswer = false;
      throw DioException(requestOptions: r, type: DioExceptionType.receiveTimeout);
    }
    return ordered;
  }

  Map<String, dynamic> _record(Map<String, dynamic> body) {
    final added = treatmentJson(description: body['description'] as String);
    treatments.add(added);
    return added;
  }
}
