import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_constants.dart';
import '../../dtos/common/page_request.dart';
import '../../interfaces/ui/search_loader.dart';
import '../../models/common/page_result.dart';
import '../../models/diagnostics/test_type_option.dart';
import '../../models/ui/search_option.dart';
import '../care/visit_hospital_provider.dart';
import '../core/service_providers.dart';

/// Searches the tests the Hospital offers for the test picker, which waits for a pause in typing.
final testTypeSearchProvider = Provider<SearchLoader>((ref) {
  final hospitalId = ref.watch(visitHospitalIdProvider);
  return (term, page) async {
    if (hospitalId == null) return PageResult<SearchOption>.empty();
    final request = PageRequest(
      page: page,
      pageSize: AppConstants.searchPageSize,
      filters: {'q': term.isEmpty ? null : term},
    );
    final types = await ref.read(testOrderServiceProvider).types(hospitalId, request);
    return types.map<SearchOption>(TestTypeOption.new);
  };
});
