import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/error_codes.dart';
import '../../dtos/guardians/save_next_of_kin_request.dart';
import '../../models/guardians/next_of_kin.dart';
import '../../utilities/http/error_message.dart';
import '../core/service_providers.dart';
import 'acting_controller.dart';

/// Whom the hospital calls about the person the screens are for.
class NextOfKinController extends AsyncNotifier<NextOfKin> {
  @override
  Future<NextOfKin> build() async {
    if (ref.watch(carePatientIdProvider) == null) return const NextOfKin();
    return ref.read(familyServiceProvider).nextOfKin();
  }

  Future<void> save({required String name, required String relationship, required String phoneNumber}) async {
    final request = SaveNextOfKinRequest(
      name: name.trim(),
      relationship: relationship.trim(),
      phoneNumber: phoneNumber.trim(),
      expectedVersion: state.value?.version,
    );
    try {
      final saved = await ref.read(familyServiceProvider).saveNextOfKin(request);
      if (ref.mounted) state = AsyncData(saved);
    } catch (error) {
      // Another guardian changed it: shows theirs.
      if (ref.mounted && apiErrorCodeOf(error) == ErrorCodes.versionConflict) ref.invalidateSelf();
      rethrow;
    }
  }
}

final nextOfKinProvider = AsyncNotifierProvider.autoDispose<NextOfKinController, NextOfKin>(NextOfKinController.new);
