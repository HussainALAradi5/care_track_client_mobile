import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_constants.dart';
import '../../dtos/common/page_request.dart';
import '../../enums/care/allergy_kind.dart';
import '../../interfaces/ui/search_loader.dart';
import '../../models/common/page_result.dart';
import '../../models/ui/search_option.dart';
import '../core/service_providers.dart';
import 'visit_hospital_provider.dart';

/// Searches the Hospital's ingredients or groups for the allergy picker, which waits for a pause in typing.
final allergySubjectSearchProvider = Provider.family<SearchLoader, AllergyKind>((ref, kind) {
  final hospitalId = ref.watch(visitHospitalIdProvider);
  return (term, page) async {
    if (hospitalId == null) return PageResult<SearchOption>.empty();
    final service = ref.read(allergyServiceProvider);
    final request = PageRequest(
      page: page,
      pageSize: AppConstants.searchPageSize,
      filters: {'q': term.isEmpty ? null : term},
    );
    if (kind == AllergyKind.group) {
      final groups = await service.groups(hospitalId, request);
      return groups.map((g) => SearchOption(id: g.id, label: g.name));
    }
    final ingredients = await service.ingredients(hospitalId, request);
    return ingredients.map((i) => SearchOption(id: i.id, label: i.name, detail: i.groupName));
  };
});
