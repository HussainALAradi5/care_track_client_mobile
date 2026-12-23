import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/texts/history_texts.dart';
import '../../../constants/visit_rules.dart';
import '../../../controllers/care/family_history_controller.dart';
import '../../../controllers/care/medical_history_controller.dart';
import '../../../dtos/care/create_family_history_request.dart';
import '../../../dtos/care/create_medical_history_request.dart';
import '../../../enums/care/family_relative_type.dart';
import '../../../enums/care/history_kind.dart';
import '../../../enums/care/medical_history_status.dart';
import '../../../models/ui/filter_option.dart';
import '../../common/feedback/form_sheet.dart';
import '../../common/inputs/filter_chips.dart';
import '../../common/inputs/long_text_field.dart';
import 'medical_history_fields.dart';

/// Adds one condition to the patient's own history or to their family's.
class AddHistorySheet extends ConsumerStatefulWidget {
  const AddHistorySheet({super.key, required this.patientId});

  final String patientId;

  @override
  ConsumerState<AddHistorySheet> createState() => _AddHistorySheetState();
}

class _AddHistorySheetState extends ConsumerState<AddHistorySheet> {
  final _condition = TextEditingController();
  final _description = TextEditingController();
  var _kind = HistoryKind.medical;
  var _status = MedicalHistoryStatus.active;
  DateTime? _onset;
  FamilyRelativeType? _relative;

  @override
  void dispose() {
    _condition.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _add() => switch (_kind) {
    HistoryKind.medical =>
      ref
          .read(medicalHistoryProvider(widget.patientId).notifier)
          .add(
            CreateMedicalHistoryRequest(
              condition: _condition.text,
              description: _description.text,
              onsetDate: _onset,
              status: _status,
            ),
          ),
    HistoryKind.family =>
      ref
          .read(familyHistoryProvider(widget.patientId).notifier)
          .add(
            CreateFamilyHistoryRequest(
              relativeType: _relative!,
              condition: _condition.text,
              description: _description.text,
              reportedAt: DateTime.now().subtract(VisitRules.clockAllowance),
            ),
          ),
  };

  @override
  Widget build(BuildContext context) {
    final complete = _condition.text.trim().isNotEmpty && (_kind == HistoryKind.medical || _relative != null);
    return FormSheet(
      title: HistoryTexts.add,
      submitLabel: HistoryTexts.add,
      submitIcon: Icons.add_rounded,
      onSubmit: complete ? _add : null,
      children: [
        FilterChips<HistoryKind>(
          label: HistoryTexts.kind,
          options: [for (final e in HistoryTexts.kinds.entries) FilterOption(value: e.key, label: e.value)],
          selected: _kind,
          onSelected: (kind) => setState(() => _kind = kind!),
        ),
        if (_kind == HistoryKind.family)
          FilterChips<FamilyRelativeType>(
            label: HistoryTexts.relative,
            options: [for (final e in HistoryTexts.relatives.entries) FilterOption(value: e.key, label: e.value)],
            selected: _relative,
            onSelected: (relative) => setState(() => _relative = relative),
          ),
        LongTextField(
          controller: _condition,
          label: HistoryTexts.condition,
          maxLength: VisitRules.historyConditionMax,
          minLines: 1,
          maxLines: 2,
          onChanged: (_) => setState(() {}),
        ),
        if (_kind == HistoryKind.medical)
          MedicalHistoryFields(
            status: _status,
            onset: _onset,
            onStatus: (status) => setState(() => _status = status),
            onOnset: (day) => setState(() => _onset = day),
          ),
        LongTextField(
          controller: _description,
          label: HistoryTexts.description,
          maxLength: VisitRules.historyDescriptionMax,
          onChanged: (_) {},
        ),
      ],
    );
  }
}
