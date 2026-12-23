import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/care/handover_candidate.dart';
import '../core/service_providers.dart';
import 'visit_hospital_provider.dart';

/// The doctors who can get the visit: those in its room first, then those at work and free. Asked again each time the sheet opens.
final handoverCandidatesProvider = FutureProvider.autoDispose.family<List<HandoverCandidate>, String>((
  ref,
  sessionId,
) async {
  final hospitalId = ref.watch(visitHospitalIdProvider);
  if (hospitalId == null) return const [];
  final [inRoom, free] = await Future.wait([
    ref.read(visitServiceProvider).handoverCandidates(hospitalId, sessionId),
    ref.read(takeoverServiceProvider).candidates(hospitalId, sessionId),
  ]);
  return [...inRoom, ...free];
});
