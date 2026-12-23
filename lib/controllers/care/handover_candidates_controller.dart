import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/care/handover_candidate.dart';
import '../core/service_providers.dart';
import 'visit_hospital_provider.dart';

/// The doctors in the visit's room now who can take it over; asked again each time the sheet opens.
final handoverCandidatesProvider = FutureProvider.autoDispose.family<List<HandoverCandidate>, String>((
  ref,
  sessionId,
) async {
  final hospitalId = ref.watch(visitHospitalIdProvider);
  return hospitalId == null ? const [] : ref.read(visitServiceProvider).handoverCandidates(hospitalId, sessionId);
});
