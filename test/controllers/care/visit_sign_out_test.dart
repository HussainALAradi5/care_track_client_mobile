import 'dart:async';
import 'dart:typed_data';

import 'package:care_track_client_mobile/constants/permission_codes.dart';
import 'package:care_track_client_mobile/controllers/auth/auth_controller.dart';
import 'package:care_track_client_mobile/controllers/care/family_history_controller.dart';
import 'package:care_track_client_mobile/controllers/care/handover_candidates_controller.dart';
import 'package:care_track_client_mobile/controllers/care/medical_history_controller.dart';
import 'package:care_track_client_mobile/controllers/care/my_allergies_controller.dart';
import 'package:care_track_client_mobile/controllers/care/my_visit_controller.dart';
import 'package:care_track_client_mobile/controllers/care/my_visit_treatments_controller.dart';
import 'package:care_track_client_mobile/controllers/care/patient_allergies_controller.dart';
import 'package:care_track_client_mobile/controllers/care/treatment_type_search.dart';
import 'package:care_track_client_mobile/controllers/care/visit_controller.dart';
import 'package:care_track_client_mobile/controllers/care/visit_summary_draft_controller.dart';
import 'package:care_track_client_mobile/controllers/care/visit_treatments_controller.dart';
import 'package:care_track_client_mobile/controllers/core/service_providers.dart';
import 'package:care_track_client_mobile/controllers/documents/visit_documents_controller.dart';
import 'package:care_track_client_mobile/controllers/pharmacy/medicine_search.dart';
import 'package:care_track_client_mobile/controllers/pharmacy/my_prescriptions_controller.dart';
import 'package:care_track_client_mobile/controllers/pharmacy/prescription_draft_controller.dart';
import 'package:care_track_client_mobile/controllers/pharmacy/visit_prescriptions_controller.dart';
import 'package:care_track_client_mobile/controllers/workforce/my_rooms_controller.dart';
import 'package:care_track_client_mobile/models/identity/session_user.dart';
import 'package:care_track_client_mobile/services/api/api_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../support/allergy_json.dart';
import '../../support/api_harness.dart';
import '../../support/prescription_json.dart';
import '../../support/visit_server.dart';

/// Holds back changes sent to [slowPaths], and their second pages, until [release] completes.
class SlowServer extends FakeServer {
  SlowServer(super.respond, this.slowPaths);

  final Set<String> slowPaths;
  final release = Completer<void>();

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? stream, Future<void>? cancel) async {
    final answer = await super.fetch(options, stream, cancel);
    final held = options.method == 'POST' || options.queryParameters['page'] == 1;
    if (held && slowPaths.contains(options.path)) await release.future;
    return answer;
  }
}

class SwitchableDoctor extends AuthController {
  @override
  Future<SessionUser?> build() async => doctor;

  void become(SessionUser? user) => state = AsyncData(user);
}

final _staffHospital = {
  'hospitalId': 'h1',
  'organizationId': 'o1',
  'code': 'H1',
  'name': 'Dev Hospital',
  'administrator': false,
  'permissions': [PermissionCodes.clinicalHistoryWrite],
};

Future<void> _settle() => Future<void>.delayed(const Duration(milliseconds: 100));

/// Waits for what the first calls load, however slow the machine is.
Future<void> _until(bool Function() ready) async {
  for (var i = 0; i < 100 && !ready(); i++) {
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<(ProviderContainer, SlowServer)> signedIn(VisitServer visit) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final server = SlowServer(
      (r) => switch (r.path) {
        '/auth/me/hospitals' => pageOf([_staffHospital]),
        '/patients/me/hospitals' => pageOf([
          {'id': 'h1', 'code': 'H1', 'name': 'Dev Hospital', 'timeZone': 'Asia/Baghdad'},
        ]),
        '/hospitals/h1/patients/u2/allergies' => allergyOverviewJson([allergyJson()]),
        '/patients/me/prescriptions' => pageOf([prescriptionJson()]),
        '/patients/me/prescriptions/rx1' => prescriptionJson(),
        medicalPath => pageOf([medicalJson(id: 'm${r.queryParameters['page']}')], hasNext: true),
        _ => visit.answer(r),
      },
      {completePath, medicalPath},
    );
    final c = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        apiClientProvider.overrideWithValue(ApiClient(FakeTokens(), dio: dioFor(server))),
        authControllerProvider.overrideWith(SwitchableDoctor.new),
      ],
    );
    addTearDown(c.dispose);
    await c.read(authControllerProvider.future);
    return (c, server);
  }

  void become(ProviderContainer c, SessionUser? user) =>
      (c.read(authControllerProvider.notifier) as SwitchableDoctor).become(user);

  test('every visit controller drops what it held when the person signs out', () async {
    final visit = VisitServer(session: sessionJson())
      ..treatments.add(treatmentJson())
      ..prescriptions = [prescriptionJson()]
      ..candidates = [
        {'clinicianId': 'u9', 'name': 'Omar Next'},
      ];
    final (c, server) = await signedIn(visit);
    c
      ..listen(visitProvider('a1'), (_, _) {})
      ..listen(visitTreatmentsProvider('s1'), (_, _) {})
      ..listen(handoverCandidatesProvider('s1'), (_, _) {})
      ..listen(medicalHistoryProvider('p1'), (_, _) {})
      ..listen(familyHistoryProvider('p1'), (_, _) {})
      ..listen(patientAllergiesProvider('p1'), (_, _) {})
      ..listen(myAllergiesProvider, (_, _) {})
      ..listen(myRoomsProvider, (_, _) {})
      ..listen(visitDocumentsProvider('a1'), (_, _) {})
      ..listen(myVisitProvider('a1'), (_, _) {})
      ..listen(myVisitTreatmentsProvider('s1'), (_, _) {})
      ..listen(visitPrescriptionsProvider('s1'), (_, _) {})
      ..listen(myPrescriptionsProvider, (_, _) {})
      ..listen(myPrescriptionProvider('rx1'), (_, _) {});
    await _until(
      () =>
          c.read(visitProvider('a1')).value != null &&
          c.read(myVisitProvider('a1')).value != null &&
          (c.read(familyHistoryProvider('p1')).value?.items.isNotEmpty ?? false),
    );
    await _settle();
    c.read(visitSummaryDraftProvider('a1').notifier).set('Private text');
    final draft = prescriptionDraftProvider('a1');
    final key = c.read(draft).requestKey;
    c.read(draft.notifier).changeItem(c.read(draft).items.single.key, (item) => item.copyWith(dose: 'Private text'));
    expect(c.read(visitPrescriptionsProvider('s1')).value?.items, hasLength(1));
    expect(c.read(myPrescriptionsProvider).value?.items, hasLength(1));
    expect(c.read(myPrescriptionProvider('rx1')).value, isNotNull);
    expect(c.read(visitProvider('a1')).value, isNotNull);
    expect(c.read(visitTreatmentsProvider('s1')).value?.items, hasLength(1));
    expect(c.read(handoverCandidatesProvider('s1')).value, hasLength(1));
    expect(c.read(medicalHistoryProvider('p1')).value?.items, hasLength(1));
    expect(c.read(familyHistoryProvider('p1')).value?.items, hasLength(1));
    expect(c.read(patientAllergiesProvider('p1')).value, isNotNull);
    expect(c.read(myAllergiesProvider).value, isNotNull);
    expect(c.read(myRoomsProvider).value, hasLength(1));
    expect(c.read(myVisitProvider('a1')).value, isNotNull);
    expect(c.read(myVisitTreatmentsProvider('s1')).value?.items, hasLength(1));

    become(c, null);
    await _settle();
    expect(c.read(visitProvider('a1')).value, isNull);
    expect(c.read(visitTreatmentsProvider('s1')).value?.items, isEmpty);
    expect(c.read(handoverCandidatesProvider('s1')).value, isEmpty);
    expect(c.read(medicalHistoryProvider('p1')).value?.items, isEmpty);
    expect(c.read(familyHistoryProvider('p1')).value?.items, isEmpty);
    expect(c.read(patientAllergiesProvider('p1')).value, isNull);
    expect(c.read(myAllergiesProvider).value, isNull);
    expect(c.read(myRoomsProvider).value, isEmpty);
    expect(c.read(visitDocumentsProvider('a1')).value, isEmpty);
    expect(c.read(myVisitProvider('a1')).value, isNull);
    expect(c.read(myVisitTreatmentsProvider('s1')).value?.items, isEmpty);
    expect(c.read(visitSummaryDraftProvider('a1')), isEmpty);
    expect(c.read(visitPrescriptionsProvider('s1')).value?.items, isEmpty);
    expect(c.read(myPrescriptionsProvider).value?.items, isEmpty);
    expect(c.read(myPrescriptionProvider('rx1')).value, isNull);
    expect(c.read(draft).items.single.dose, isEmpty);
    expect(c.read(draft).requestKey, isNot(key));
    final calls = server.requests.length;
    expect((await c.read(treatmentTypeSearchProvider)('', 0)).items, isEmpty);
    expect((await c.read(medicineSearchProvider)('', 0)).items, isEmpty);
    expect(server.requests.length, calls, reason: 'signed out, the picker asks nothing');
  });

  test('a draft nobody is looking at goes at sign-out too, even when the same person comes back', () async {
    final (c, _) = await signedIn(VisitServer());
    c.listen(authControllerProvider, (_, _) {});
    c.read(visitSummaryDraftProvider('a1').notifier).set('Private text');
    await _settle();
    expect(c.read(visitSummaryDraftProvider('a1')), 'Private text');
    become(c, null);
    await _settle();
    become(c, doctor);
    await _settle();
    expect(c.read(visitSummaryDraftProvider('a1')), isEmpty);
  });

  test('an answer that arrives after signing out is dropped', () async {
    final (c, server) = await signedIn(VisitServer(session: sessionJson()));
    c.listen(visitProvider('a1'), (_, _) {});
    await _until(() => c.read(visitProvider('a1')).value != null);
    expect(c.read(visitProvider('a1')).value?.session?.isOpen, isTrue);
    final finishing = c.read(visitProvider('a1').notifier).finish('Rest');
    await _settle();
    become(c, null);
    await _settle();
    server.release.complete();
    await finishing;
    await _settle();
    expect(c.read(visitProvider('a1')).value, isNull);
  });

  test('a further page that arrives after signing out is dropped', () async {
    final (c, server) = await signedIn(VisitServer());
    final history = medicalHistoryProvider('p1');
    c.listen(history, (_, _) {});
    await _until(() => c.read(history).value?.items.isNotEmpty ?? false);
    expect(c.read(history).value?.items, hasLength(1));
    final loading = c.read(history.notifier).loadMore();
    await _settle();
    become(c, null);
    await _settle();
    server.release.complete();
    await loading;
    expect(c.read(history).value?.items, isEmpty);
  });
}
