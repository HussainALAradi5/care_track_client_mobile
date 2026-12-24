import '../../enums/pharmacy/medicine_control.dart';

/// One row of a type-to-search picker. [none] is the "no choice" row of a filter.
class SearchOption {
  const SearchOption({required this.id, required this.label, this.detail, this.control});

  static const none = SearchOption(id: '', label: '');

  final String id;
  final String label;
  final String? detail;

  /// Only for a medicine: how strictly it is controlled.
  final MedicineControl? control;

  bool get isNone => id.isEmpty;
}
