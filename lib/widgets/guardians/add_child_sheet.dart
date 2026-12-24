import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/family_rules.dart';
import '../../constants/guardian_styles.dart';
import '../../constants/identity_styles.dart';
import '../../constants/texts/family_texts.dart';
import '../../controllers/facilities/hospital_picker.dart';
import '../../controllers/guardians/family_controller.dart';
import '../../dtos/guardians/ask_guardianship_request.dart';
import '../../enums/guardians/guardian_relationship.dart';
import '../../enums/identity/gender.dart';
import '../../models/guardians/my_child.dart';
import '../../models/ui/search_option.dart';
import '../common/feedback/form_sheet.dart';
import '../common/inputs/birth_date_field.dart';
import '../common/inputs/filter_chips.dart';
import '../common/inputs/search_select_field.dart';

/// Asks a hospital to let the person look after a child: a new one, or [known], a child they already look after
/// elsewhere.
class AddChildSheet extends ConsumerStatefulWidget {
  const AddChildSheet({super.key, this.known, required this.onSent});

  final MyChild? known;

  /// Told the hospital's name.
  final ValueChanged<String> onSent;

  @override
  ConsumerState<AddChildSheet> createState() => _AddChildSheetState();
}

class _AddChildSheetState extends ConsumerState<AddChildSheet> {
  static const _childYearsAgo = 5;

  late final _name = TextEditingController(text: widget.known?.childName);
  late DateTime? _birthDate = widget.known?.birthDate;
  late GuardianRelationship? _relationship = widget.known?.relationship;
  Gender? _gender;
  SearchOption? _hospital;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final child = await ref
        .read(familyProvider.notifier)
        .ask(
          AskGuardianshipRequest(
            hospitalId: _hospital!.id,
            childName: _name.text.trim(),
            birthDate: _birthDate!,
            gender: _gender!,
            relationship: _relationship!,
            childId: widget.known?.childId,
          ),
        );
    widget.onSent(child.hospitalName);
  }

  @override
  Widget build(BuildContext context) {
    final known = widget.known;
    final isComplete =
        _name.text.trim().isNotEmpty &&
        _birthDate != null &&
        _gender != null &&
        _relationship != null &&
        _hospital != null;
    return FormSheet(
      title: known == null ? FamilyTexts.add : FamilyTexts.hospitalTitle(known.childName),
      hint: FamilyTexts.addLead,
      submitLabel: FamilyTexts.send,
      submitIcon: Icons.send_rounded,
      onSubmit: isComplete ? _send : null,
      children: [
        if (known == null) ...[
          TextField(
            controller: _name,
            maxLength: FamilyRules.nameMax,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(
              labelText: FamilyTexts.childName,
              helperText: FamilyTexts.childNameHint,
              prefixIcon: const Icon(GuardianStyles.child),
            ),
            onChanged: (_) => setState(() {}),
          ),
          BirthDateField(
            label: FamilyTexts.birthDate,
            value: _birthDate,
            startYearsAgo: _childYearsAgo,
            onChanged: (day) => setState(() => _birthDate = day),
          ),
        ],
        FilterChips<Gender>(
          label: FamilyTexts.gender,
          options: IdentityStyles.genders,
          selected: _gender,
          onSelected: (gender) => setState(() => _gender = gender),
        ),
        FilterChips<GuardianRelationship>(
          label: FamilyTexts.relationship,
          options: GuardianStyles.relationships,
          selected: _relationship,
          onSelected: (relationship) => setState(() => _relationship = relationship),
        ),
        SearchSelectField(
          label: FamilyTexts.hospital,
          placeholder: FamilyTexts.hospitalPlaceholder,
          icon: Icons.local_hospital_rounded,
          value: _hospital,
          load: ref.read(hospitalPickerProvider),
          onChanged: (hospital) => setState(() => _hospital = hospital),
        ),
      ],
    );
  }
}
