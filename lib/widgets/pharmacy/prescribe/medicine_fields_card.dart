import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/prescription_rules.dart';
import '../../../constants/texts/prescription_texts.dart';
import '../../../controllers/pharmacy/medicine_search.dart';
import '../../../controllers/pharmacy/prescription_draft_controller.dart';
import '../../../models/pharmacy/prescription_draft_item.dart';
import '../../../models/ui/search_option.dart';
import '../../../validations/pharmacy/prescription_amounts.dart';
import '../../common/inputs/long_text_field.dart';
import '../../common/inputs/number_field.dart';
import '../../common/inputs/search_select_field.dart';
import 'medicine_allergy_result.dart';
import 'medicine_control_note.dart';

/// One medicine of the form: which one, and how to take it. What is typed goes straight to the draft.
class MedicineFieldsCard extends ConsumerStatefulWidget {
  const MedicineFieldsCard({
    super.key,
    required this.appointmentId,
    required this.item,
    required this.number,
    required this.canRemove,
  });

  final String appointmentId;
  final PrescriptionDraftItem item;
  final int number;
  final bool canRemove;

  @override
  ConsumerState<MedicineFieldsCard> createState() => _MedicineFieldsCardState();
}

class _MedicineFieldsCardState extends ConsumerState<MedicineFieldsCard> {
  late final _dose = TextEditingController(text: widget.item.dose);
  late final _route = TextEditingController(text: widget.item.route);
  late final _frequency = TextEditingController(text: widget.item.frequency);
  late final _days = TextEditingController(text: widget.item.days);
  late final _amount = TextEditingController(text: widget.item.amount);
  var _repeated = false;

  PrescriptionDraftController get _draft => ref.read(prescriptionDraftProvider(widget.appointmentId).notifier);

  @override
  void dispose() {
    for (final field in [_dose, _route, _frequency, _days, _amount]) {
      field.dispose();
    }
    super.dispose();
  }

  void _choose(SearchOption? medicine) {
    if (medicine == null) return;
    final chosen = _draft.chooseMedicine(widget.item.key, medicine);
    setState(() => _repeated = !chosen);
  }

  void _change(PrescriptionDraftItem Function(PrescriptionDraftItem item) change) =>
      _draft.changeItem(widget.item.key, change);

  Widget _text(TextEditingController field, String label, int maxLength, ValueChanged<String> onChanged) =>
      LongTextField(
        controller: field,
        label: label,
        maxLength: maxLength,
        minLines: 1,
        maxLines: 3,
        onChanged: onChanged,
      );

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: AppSpacing.card,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.medium,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  PrescriptionTexts.medicineNumber(widget.number),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              if (widget.canRemove)
                IconButton(
                  tooltip: PrescriptionTexts.removeMedicine,
                  onPressed: () => _draft.removeItem(widget.item.key),
                  icon: const Icon(Icons.delete_outline_rounded),
                ),
            ],
          ),
          SearchSelectField(
            label: PrescriptionTexts.medicine,
            placeholder: PrescriptionTexts.chooseMedicine,
            icon: Icons.search_rounded,
            value: widget.item.medicine,
            load: ref.watch(medicineSearchProvider),
            onChanged: _choose,
            errorText: _repeated ? PrescriptionTexts.alreadyOnList : null,
          ),
          if (widget.item.medicine != null) MedicineControlNote(item: widget.item),
          if (widget.item.medicine != null)
            MedicineAllergyResultView(appointmentId: widget.appointmentId, item: widget.item),
          _text(_dose, PrescriptionTexts.dose, PrescriptionRules.doseMax, (v) => _change((i) => i.copyWith(dose: v))),
          _text(
            _route,
            PrescriptionTexts.route,
            PrescriptionRules.routeMax,
            (v) => _change((i) => i.copyWith(route: v)),
          ),
          _text(
            _frequency,
            PrescriptionTexts.frequency,
            PrescriptionRules.frequencyMax,
            (v) => _change((i) => i.copyWith(frequency: v)),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.medium,
            children: [
              Expanded(
                child: NumberField(
                  controller: _days,
                  label: PrescriptionTexts.days,
                  rule: PrescriptionTexts.daysRule,
                  isValid: parseDays(widget.item.days) != null,
                  onChanged: (v) => _change((i) => i.copyWith(days: v)),
                ),
              ),
              Expanded(
                child: NumberField(
                  controller: _amount,
                  label: PrescriptionTexts.amount,
                  rule: PrescriptionTexts.amountRule,
                  decimal: true,
                  isValid: parseAmount(widget.item.amount) != null,
                  onChanged: (v) => _change((i) => i.copyWith(amount: v)),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
