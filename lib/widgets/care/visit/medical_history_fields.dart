import 'package:flutter/material.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/texts/history_texts.dart';
import '../../../constants/visit_rules.dart';
import '../../../constants/visit_styles.dart';
import '../../../enums/care/medical_history_status.dart';
import '../../../models/ui/filter_option.dart';
import '../../../utilities/time/dates.dart';
import '../../common/inputs/filter_chips.dart';
import '../../common/inputs/picker_field.dart';
import '../../common/pickers/app_pickers.dart';

/// What only the patient's own conditions have: whether it still lasts, and since when.
class MedicalHistoryFields extends StatelessWidget {
  const MedicalHistoryFields({
    super.key,
    required this.status,
    required this.onset,
    required this.onStatus,
    required this.onOnset,
  });

  final MedicalHistoryStatus status;
  final DateTime? onset;
  final ValueChanged<MedicalHistoryStatus> onStatus;
  final ValueChanged<DateTime> onOnset;

  Future<void> _pickOnset(BuildContext context) async {
    final today = startOfDay(DateTime.now());
    final picked = await AppPickers.date(
      context,
      initialDate: onset ?? today,
      firstDate: DateTime(today.year - VisitRules.onsetYearsBack),
      lastDate: today,
    );
    if (picked != null) onOnset(picked);
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      FilterChips<MedicalHistoryStatus>(
        label: HistoryTexts.status,
        options: [for (final e in VisitStyles.history.entries) FilterOption(value: e.key, label: e.value.label)],
        selected: status,
        onSelected: (value) => onStatus(value!),
      ),
      const SizedBox(height: AppSpacing.medium),
      PickerField(
        label: HistoryTexts.onset,
        value: onset == null ? HistoryTexts.noOnset : longDate(onset!),
        icon: Icons.event_rounded,
        onTap: () => _pickOnset(context),
      ),
    ],
  );
}
