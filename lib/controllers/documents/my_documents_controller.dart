import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../dtos/common/page_request.dart';
import '../../models/common/page_result.dart';
import '../../models/common/paged_items.dart';
import '../../models/documents/written_document.dart';
import '../care/hospital_paged_controller.dart';
import '../core/service_providers.dart';
import '../guardians/acting_controller.dart';

/// The patient's documents from every hospital, newest first, keyed on whose they are so nobody sees another's.
class MyDocumentsController extends HospitalPagedController<WrittenDocument> {
  @override
  String? watchHospitalId() => ref.watch(carePatientIdProvider);

  @override
  String? readHospitalId() => ref.read(carePatientIdProvider);

  @override
  Future<PageResult<WrittenDocument>> fetch(String hospitalId, PageRequest request) =>
      ref.read(writtenDocumentServiceProvider).mine(request);
}

final myDocumentsProvider = AsyncNotifierProvider<MyDocumentsController, PagedItems<WrittenDocument>>(
  MyDocumentsController.new,
);

/// One of the patient's documents with its body.
final myDocumentProvider = FutureProvider.autoDispose.family<WrittenDocument, String>((ref, id) {
  ref.watch(carePatientIdProvider);
  return ref.read(writtenDocumentServiceProvider).mineById(id);
});
