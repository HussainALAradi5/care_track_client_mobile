import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/texts/visit_texts.dart';
import '../../../constants/visit_rules.dart';
import '../../../controllers/care/treatment_type_search.dart';
import '../../../controllers/care/visit_controller.dart';
import '../../../models/ui/search_option.dart';
import '../../../utilities/chat/client_key.dart';
import '../../common/feedback/form_sheet.dart';
import '../../common/inputs/long_text_field.dart';
import '../../common/inputs/search_select_field.dart';

/// Records one treatment: which one, what was done and how it went.
class AddTreatmentSheet extends ConsumerStatefulWidget {
  const AddTreatmentSheet({super.key, required this.appointmentId});

  final String appointmentId;

  @override
  ConsumerState<AddTreatmentSheet> createState() => _AddTreatmentSheetState();
}

class _AddTreatmentSheetState extends ConsumerState<AddTreatmentSheet> {
  final _description = TextEditingController();
  final _outcome = TextEditingController();
  final _requestKey = generateClientKey();
  SearchOption? _type;

  @override
  void dispose() {
    _description.dispose();
    _outcome.dispose();
    super.dispose();
  }

  Future<void> _add() => ref
      .read(visitProvider(widget.appointmentId).notifier)
      .addTreatment(_type!.id, description: _description.text, outcome: _outcome.text, requestKey: _requestKey);

  void _changed(String _) => setState(() {});

  @override
  Widget build(BuildContext context) {
    final complete = _type != null && _description.text.trim().isNotEmpty && _outcome.text.trim().isNotEmpty;
    return FormSheet(
      title: VisitTexts.addTreatment,
      submitLabel: VisitTexts.addTreatment,
      submitIcon: Icons.add_rounded,
      onSubmit: complete ? _add : null,
      children: [
        SearchSelectField(
          label: VisitTexts.treatmentType,
          placeholder: VisitTexts.chooseTreatment,
          icon: Icons.search_rounded,
          value: _type,
          load: ref.watch(treatmentTypeSearchProvider),
          onChanged: (type) => setState(() => _type = type),
        ),
        LongTextField(
          controller: _description,
          label: VisitTexts.whatWasDone,
          maxLength: VisitRules.treatmentDescriptionMax,
          onChanged: _changed,
        ),
        LongTextField(
          controller: _outcome,
          label: VisitTexts.outcome,
          maxLength: VisitRules.treatmentOutcomeMax,
          onChanged: _changed,
        ),
      ],
    );
  }
}
