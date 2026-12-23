import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/texts/common_texts.dart';
import '../../dtos/care/close_allergy_request.dart';
import '../../dtos/care/create_allergy_request.dart';
import '../../models/care/allergy_overview.dart';
import '../../models/common/user_facing_error.dart';
import '../core/service_providers.dart';
import 'medicine_allergy_controller.dart';
import 'visit_hospital_provider.dart';

/// One patient's allergies as the care team sees them, closed ones too; null while no Hospital is selected.
class PatientAllergiesController extends AsyncNotifier<AllergyOverview?> {
  PatientAllergiesController(this.patientId);

  final String patientId;

  @override
  Future<AllergyOverview?> build() async {
    final hospitalId = ref.watch(visitHospitalIdProvider);
    return hospitalId == null ? null : ref.read(allergyServiceProvider).overview(hospitalId, patientId);
  }

  /// Loads the allergies and every medicine's result again. A failure shows as one: old allergies could mislead.
  Future<void> reload() async {
    if (!ref.mounted) return;
    ref.invalidate(medicineAllergyProvider);
    ref.invalidateSelf();
    await future.then<void>((_) {}, onError: (_) {});
  }

  /// [requestKey] is the same for every try with the same content, so an allergy whose answer was lost is saved once.
  Future<void> add(CreateAllergyRequest request, {required String requestKey}) => _change(
    (hospitalId) => ref.read(allergyServiceProvider).record(hospitalId, patientId, request, requestKey: requestKey),
  );

  Future<void> close(String allergyId, String reason) => _change(
    (hospitalId) =>
        ref.read(allergyServiceProvider).close(hospitalId, patientId, allergyId, CloseAllergyRequest(reason: reason)),
  );

  Future<void> confirmNone() =>
      _change((hospitalId) => ref.read(allergyServiceProvider).confirmNone(hospitalId, patientId));

  /// The server decides the state, so every try is followed by a load, also when its answer was lost and it may be saved.
  Future<void> _change(Future<Object?> Function(String hospitalId) call) async {
    final hospitalId = ref.read(visitHospitalIdProvider);
    if (hospitalId == null) throw const UserFacingError(CommonTexts.genericError);
    try {
      await call(hospitalId);
    } finally {
      await reload();
    }
  }
}

final patientAllergiesProvider = AsyncNotifierProvider.autoDispose
    .family<PatientAllergiesController, AllergyOverview?, String>(PatientAllergiesController.new);
