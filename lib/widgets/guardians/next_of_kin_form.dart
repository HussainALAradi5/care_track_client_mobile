import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_spacing.dart';
import '../../constants/family_rules.dart';
import '../../constants/identity_rules.dart';
import '../../constants/texts/family_texts.dart';
import '../../controllers/guardians/next_of_kin_controller.dart';
import '../../models/guardians/next_of_kin.dart';
import '../../validations/identity/phone.dart';
import '../common/buttons/app_button.dart';
import '../common/feedback/app_snack.dart';
import '../../utilities/text/digits.dart';

/// Name, relationship and phone number of the next of kin, starting from what is [stored].
class NextOfKinForm extends ConsumerStatefulWidget {
  const NextOfKinForm({super.key, required this.stored});

  final NextOfKin stored;

  @override
  ConsumerState<NextOfKinForm> createState() => _NextOfKinFormState();
}

class _NextOfKinFormState extends ConsumerState<NextOfKinForm> {
  late final _name = TextEditingController(text: widget.stored.name);
  late final _relationship = TextEditingController(text: widget.stored.relationship);
  late final _phone = TextEditingController(text: widget.stored.phoneNumber);

  @override
  void dispose() {
    _name.dispose();
    _relationship.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final messengerContext = ScaffoldMessenger.of(context).context;
    await ref
        .read(nextOfKinProvider.notifier)
        .save(name: _name.text, relationship: _relationship.text, phoneNumber: _phone.text);
    if (messengerContext.mounted) AppSnack.success(messengerContext, FamilyTexts.saved);
  }

  @override
  Widget build(BuildContext context) {
    final isComplete =
        _name.text.trim().isNotEmpty &&
        _relationship.text.trim().isNotEmpty &&
        IdentityRules.phoneE164.hasMatch(_phone.text.trim());
    void changed(String _) => setState(() {});
    return Column(
      children: [
        TextField(
          controller: _name,
          maxLength: FamilyRules.nameMax,
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(labelText: FamilyTexts.kinName),
          onChanged: changed,
        ),
        TextField(
          controller: _relationship,
          maxLength: FamilyRules.relationshipMax,
          decoration: InputDecoration(
            labelText: FamilyTexts.kinRelationship,
            helperText: FamilyTexts.kinRelationshipHint,
          ),
          onChanged: changed,
        ),
        const SizedBox(height: AppSpacing.small),
        TextField(
          controller: _phone,
          keyboardType: TextInputType.phone,
          textDirection: TextDirection.ltr,
          textAlign: Directionality.of(context) == TextDirection.rtl ? TextAlign.right : TextAlign.left,
          inputFormatters: const [LatinDigitsFormatter()],
          decoration: InputDecoration(
            labelText: FamilyTexts.kinPhone,
            helperText: FamilyTexts.kinPhoneHint,
            helperMaxLines: 2,
            errorText: isValidOptionalPhone(_phone.text) ? null : FamilyTexts.kinPhoneInvalid,
          ),
          onChanged: changed,
        ),
        const SizedBox(height: AppSpacing.medium),
        AppButton(
          label: FamilyTexts.save,
          icon: Icons.save_rounded,
          expand: true,
          onPressed: isComplete ? _save : null,
        ),
      ],
    );
  }
}
