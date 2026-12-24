import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_constants.dart';
import '../../dtos/facilities/hospital_search.dart';
import '../../interfaces/ui/search_loader.dart';
import '../../utilities/facilities/search_options.dart';
import '../core/service_providers.dart';

/// Every active hospital by name, for a picker that waits for a pause in typing.
final hospitalPickerProvider = Provider<SearchLoader>(
  (ref) => (term, page) async {
    final search = HospitalSearch(name: term);
    final found = await ref.read(publicCatalogServiceProvider).hospitals(search, page, AppConstants.searchPageSize);
    return found.map(hospitalOption);
  },
);
