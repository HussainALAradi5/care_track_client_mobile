import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_constants.dart';
import '../../constants/texts/visit_texts.dart';
import '../../dtos/common/page_request.dart';
import '../../interfaces/ui/search_loader.dart';
import '../../models/common/page_result.dart';
import '../../models/ui/search_option.dart';
import '../core/service_providers.dart';
import 'visit_hospital_provider.dart';

/// What the server calls a treatment that can be recorded now.
const _active = 'ACTIVE';

/// Searches the Hospital's active treatments for the treatment picker, which waits for a pause in typing.
final treatmentTypeSearchProvider = Provider<SearchLoader>((ref) {
  final hospitalId = ref.watch(visitHospitalIdProvider);
  return (term, page) async {
    if (hospitalId == null) return PageResult<SearchOption>.empty();
    final request = PageRequest(
      page: page,
      pageSize: AppConstants.searchPageSize,
      filters: {'q': term.isEmpty ? null : term, 'status': _active},
    );
    final types = await ref.read(visitServiceProvider).treatmentTypes(hospitalId, request);
    return types.map(
      (t) => SearchOption(id: t.id, label: t.name, detail: VisitTexts.typeDetail(t.category, t.durationMinutes)),
    );
  };
});
