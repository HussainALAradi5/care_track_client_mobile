import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../guardians/acting_controller.dart';
import '../../constants/app_constants.dart';
import '../../dtos/common/page_request.dart';
import '../../models/care/patient_context.dart';
import '../../models/identity/enrolled_hospital.dart';
import '../auth/auth_controller.dart';
import '../core/service_providers.dart';
import '../ui/language_controller.dart';

/// The Hospitals of the person the screens are for and the selected one, remembered between launches.
class PatientContextController extends AsyncNotifier<PatientContext> {
  String? _loadedFor;

  @override
  Future<PatientContext> build() async {
    // Names come in the language of the app.
    ref.watch(languageProvider);
    final patientId = ref.watch(carePatientIdProvider);
    // Riverpod keeps the last value through a reload; another person's hospitals must not stay.
    if (patientId != _loadedFor) state = const AsyncLoading();
    _loadedFor = patientId;
    final user = await ref.watch(authControllerProvider.future);
    if (user == null) return const PatientContext(hospitals: [], selectedId: null);
    final page = await ref
        .read(enrollmentServiceProvider)
        .myHospitals(const PageRequest(page: 0, pageSize: AppConstants.maxEnrollments));
    final stored = ref.read(sharedPreferencesProvider).getString(AppConstants.hospitalKey);
    return PatientContext(hospitals: page.items, selectedId: stored);
  }

  /// Registers the caller at a Hospital and makes it the selected one.
  Future<EnrolledHospital> register(String hospitalId) async {
    final hospital = await ref.read(enrollmentServiceProvider).enrollMe(hospitalId);
    await ref.read(sharedPreferencesProvider).setString(AppConstants.hospitalKey, hospital.id);
    ref.invalidateSelf();
    await future;
    return hospital;
  }

  Future<void> select(String hospitalId) async {
    final current = state.value;
    if (current == null || current.selectedId == hospitalId) return;
    state = AsyncData(PatientContext(hospitals: current.hospitals, selectedId: hospitalId));
    // Remembered for the person themself only.
    if (ref.read(childInCareProvider) != null) return;
    await ref.read(sharedPreferencesProvider).setString(AppConstants.hospitalKey, hospitalId);
  }
}

final patientContextProvider = AsyncNotifierProvider<PatientContextController, PatientContext>(
  PatientContextController.new,
);

/// The Hospital every patient screen works in (null while loading or when not enrolled).
final selectedHospitalProvider = Provider<EnrolledHospital?>(
  (ref) => ref.watch(patientContextProvider).value?.hospital,
);
