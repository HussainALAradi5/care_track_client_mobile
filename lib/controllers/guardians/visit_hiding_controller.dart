import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/texts/common_texts.dart';
import '../../models/common/user_facing_error.dart';
import '../../models/guardians/visit_hiding.dart';
import '../care/visit_hospital_provider.dart';
import '../core/service_providers.dart';

/// Whether a child's visit is kept from the guardians; null while no Hospital is selected.
class VisitHidingController extends AsyncNotifier<VisitHiding?> {
  VisitHidingController(this.appointmentId);

  final String appointmentId;

  @override
  Future<VisitHiding?> build() async {
    final hospitalId = ref.watch(visitHospitalIdProvider);
    return hospitalId == null ? null : ref.read(guardianshipServiceProvider).hiding(hospitalId, appointmentId);
  }

  Future<void> hide(String reason) =>
      _change((hospitalId) => ref.read(guardianshipServiceProvider).hide(hospitalId, appointmentId, reason));

  Future<void> show() => _change((hospitalId) => ref.read(guardianshipServiceProvider).show(hospitalId, appointmentId));

  /// Read again whatever the outcome: a colleague may have changed it, or the answer was lost.
  Future<void> _change(Future<void> Function(String hospitalId) call) async {
    final hospitalId = ref.read(visitHospitalIdProvider);
    if (hospitalId == null) throw const UserFacingError(CommonTexts.genericError);
    try {
      await call(hospitalId);
    } finally {
      if (ref.mounted) {
        ref.invalidateSelf();
        await future.then<void>((_) {}, onError: (_) {});
      }
    }
  }
}

final visitHidingProvider = AsyncNotifierProvider.autoDispose.family<VisitHidingController, VisitHiding?, String>(
  VisitHidingController.new,
);
