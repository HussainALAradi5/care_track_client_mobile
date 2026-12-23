import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../constants/allergy_rules.dart';
import '../../../../constants/texts/allergy_texts.dart';
import '../../../../controllers/care/patient_allergies_controller.dart';
import '../../../../dtos/care/create_allergy_request.dart';
import '../../../../enums/care/allergy_kind.dart';
import '../../../../enums/care/allergy_severity.dart';
import '../../../../models/ui/filter_option.dart';
import '../../../../models/ui/search_option.dart';
import '../../../../utilities/chat/client_key.dart';
import '../../../common/feedback/form_sheet.dart';
import '../../../common/inputs/filter_chips.dart';
import '../../../common/inputs/long_text_field.dart';
import 'allergy_subject_field.dart';

/// Records one allergy: to what, the reaction and how severe it is.
class AddAllergySheet extends ConsumerStatefulWidget {
  const AddAllergySheet({super.key, required this.patientId});

  final String patientId;

  @override
  ConsumerState<AddAllergySheet> createState() => _AddAllergySheetState();
}

class _AddAllergySheetState extends ConsumerState<AddAllergySheet> {
  final _name = TextEditingController();
  final _reaction = TextEditingController();
  var _kind = AllergyKind.ingredient;
  var _severity = AllergySeverity.unknown;
  SearchOption? _subject;
  var _requestKey = generateClientKey();
  String? _tried;

  @override
  void dispose() {
    _name.dispose();
    _reaction.dispose();
    super.dispose();
  }

  bool get _isComplete => _kind == AllergyKind.written ? _name.text.trim().isNotEmpty : _subject != null;

  /// The key stays for another try of the same content and changes with it.
  Future<void> _add() {
    final request = CreateAllergyRequest(
      kind: _kind,
      subjectId: _subject?.id,
      writtenName: _name.text,
      reaction: _reaction.text,
      severity: _severity,
    );
    final content = '${request.toJson()}';
    if (_tried != null && _tried != content) _requestKey = generateClientKey();
    _tried = content;
    return ref.read(patientAllergiesProvider(widget.patientId).notifier).add(request, requestKey: _requestKey);
  }

  void _chooseKind(AllergyKind? kind) {
    if (kind == null || kind == _kind) return;
    setState(() {
      _kind = kind;
      _subject = null;
    });
  }

  @override
  Widget build(BuildContext context) => FormSheet(
    title: AllergyTexts.add,
    submitLabel: AllergyTexts.add,
    submitIcon: Icons.add_rounded,
    onSubmit: _isComplete ? _add : null,
    children: [
      FilterChips<AllergyKind>(
        label: AllergyTexts.kind,
        options: [for (final e in AllergyTexts.kinds.entries) FilterOption(value: e.key, label: e.value)],
        selected: _kind,
        onSelected: _chooseKind,
      ),
      AllergySubjectField(
        kind: _kind,
        subject: _subject,
        name: _name,
        onSubject: (subject) => setState(() => _subject = subject),
        onName: (_) => setState(() {}),
      ),
      LongTextField(
        controller: _reaction,
        label: AllergyTexts.reaction,
        maxLength: AllergyRules.reactionMax,
        onChanged: (_) {},
      ),
      FilterChips<AllergySeverity>(
        label: AllergyTexts.severity,
        options: [for (final e in AllergyTexts.severities.entries) FilterOption(value: e.key, label: e.value)],
        selected: _severity,
        onSelected: (severity) => setState(() => _severity = severity!),
      ),
    ],
  );
}
