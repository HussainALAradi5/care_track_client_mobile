import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_constants.dart';
import '../../dtos/common/page_request.dart';
import '../../models/documents/written_document.dart';
import '../care/visit_hospital_provider.dart';
import '../core/service_providers.dart';
import '../ui/language_controller.dart';

/// The documents written for one visit, by its appointment (the first page is all a visit realistically has).
final visitDocumentsProvider = FutureProvider.autoDispose.family<List<WrittenDocument>, String>((
  ref,
  appointmentId,
) async {
  ref.watch(languageProvider);
  final hospitalId = ref.watch(visitHospitalIdProvider);
  if (hospitalId == null) return const [];
  final page = await ref
      .read(writtenDocumentServiceProvider)
      .forVisit(hospitalId, appointmentId, const PageRequest(page: 0, pageSize: AppConstants.pageSize));
  return page.items;
});

/// One visit document with its body.
final visitDocumentProvider = FutureProvider.autoDispose
    .family<WrittenDocument, ({String hospitalId, String appointmentId, String documentId})>((ref, key) {
      ref.watch(visitHospitalIdProvider);
      return ref.read(writtenDocumentServiceProvider).getForVisit(key.hospitalId, key.appointmentId, key.documentId);
    });
