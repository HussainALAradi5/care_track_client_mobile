import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/texts/common_texts.dart';
import '../../models/care/medicine_allergy.dart';
import '../../models/common/user_facing_error.dart';
import '../core/service_providers.dart';
import 'visit_hospital_provider.dart';

/// One medicine compared with the allergies of a visit's patient. Each medicine has its own answer, so a late one can
/// never show under another medicine.
final medicineAllergyProvider = FutureProvider.autoDispose
    .family<MedicineAllergy, ({String sessionId, String medicineId})>((ref, of) async {
      final hospitalId = ref.watch(visitHospitalIdProvider);
      if (hospitalId == null) throw const UserFacingError(CommonTexts.forbidden);
      return ref.read(allergyServiceProvider).check(hospitalId, of.sessionId, of.medicineId);
    });
