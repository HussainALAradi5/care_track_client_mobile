import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_constants.dart';
import '../../constants/control_styles.dart';
import '../../constants/texts/prescription_texts.dart';
import '../../dtos/common/page_request.dart';
import '../../interfaces/ui/search_loader.dart';
import '../../models/common/page_result.dart';
import '../../models/ui/search_option.dart';
import '../care/visit_hospital_provider.dart';
import '../core/service_providers.dart';

/// Searches the Hospital's active medicines for the medicine picker, which waits for a pause in typing.
final medicineSearchProvider = Provider<SearchLoader>((ref) {
  final hospitalId = ref.watch(visitHospitalIdProvider);
  return (term, page) async {
    if (hospitalId == null) return PageResult<SearchOption>.empty();
    final request = PageRequest(
      page: page,
      pageSize: AppConstants.searchPageSize,
      filters: {'q': term.isEmpty ? null : term, 'status': AppConstants.activeStatus},
    );
    final medicines = await ref.read(prescriptionServiceProvider).medicines(hospitalId, request);
    return medicines.map(
      (m) => SearchOption(
        id: m.id,
        label: PrescriptionTexts.named(m.name, m.strength),
        detail: [PrescriptionTexts.forms[m.form]!, m.genericName, ?controlStyles[m.control]?.label].join(' · '),
        control: m.control,
      ),
    );
  };
});
