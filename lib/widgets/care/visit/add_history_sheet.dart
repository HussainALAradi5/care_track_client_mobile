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
import '../../../utilities/chat/client_key.dart';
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
  var _requestKey = generateClientKey();
  String? _tried;

  @override
  void dispose() {
    _condition.dispose();
    _description.dispose();
    super.dispose();
  }

  /// The key stays for another try of the same content and changes with it. When the patient told it is no part of that:
  /// it is the moment of each try.
  Future<void> _add() {
    final content = '${[_kind, _condition.text, _description.text, _onset, _status, _relative]}';
    if (_tried != null && _tried != content) _requestKey = generateClientKey();
    _tried = content;
    return _send();
  }

  Future<void> _send() => switch (_kind) {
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
            requestKey: _requestKey,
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
            requestKey: _requestKey,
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
