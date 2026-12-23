import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../dtos/care/ask_takeover_request.dart';
import '../../models/care/clinical_session.dart';
import '../../models/care/takeover_request.dart';
import '../../utilities/http/refused_change.dart';
import '../core/service_providers.dart';
import 'visit_controller.dart';
import 'visit_hospital_provider.dart';

/// The colleague asked to take over the open visit of an appointment, for the two doctors it concerns; null when nobody
/// was asked. Read again with every newer visit, because an answer changes the visit too.
class TakeoverController extends AsyncNotifier<TakeoverRequest?> {
  TakeoverController(this.appointmentId);

  final String appointmentId;

  @override
  Future<TakeoverRequest?> build() async {
    final hospitalId = ref.watch(visitHospitalIdProvider);
    final session = ref.watch(visitProvider(appointmentId).select((visit) => visit.value?.session));
    if (hospitalId == null || session == null || !session.isOpen) return null;
    return ref.read(takeoverServiceProvider).waiting(hospitalId, session.id);
  }

  Future<void> ask(ClinicalSession session, String doctorId, String reason) => _change((hospitalId) {
    final request = AskTakeoverRequest(doctorId: doctorId, reason: reason, expectedVersion: session.version);
    return ref.read(takeoverServiceProvider).ask(hospitalId, session.id, request);
  });

  Future<void> decline(TakeoverRequest request) => _change((hospitalId) async {
    await ref.read(takeoverServiceProvider).decline(hospitalId, request.id);
    return null;
  });

  Future<void> withdraw(TakeoverRequest request) => _change((hospitalId) async {
    await ref.read(takeoverServiceProvider).withdraw(hospitalId, request.id);
    return null;
  });

  /// A refusal means the visit or the request moved on, so the visit is read again, and the request with it.
  Future<void> _change(Future<TakeoverRequest?> Function(String hospitalId) call) async {
    final hospitalId = ref.read(visitHospitalIdProvider);
    if (hospitalId == null) return;
    final changed = await reloadingWhenRefused(() => call(hospitalId), () async {
      if (ref.mounted) await ref.read(visitProvider(appointmentId).notifier).reload();
    });
    if (ref.mounted && ref.read(visitHospitalIdProvider) == hospitalId) state = AsyncData(changed);
  }
}

final takeoverProvider = AsyncNotifierProvider.autoDispose.family<TakeoverController, TakeoverRequest?, String>(
  TakeoverController.new,
);
