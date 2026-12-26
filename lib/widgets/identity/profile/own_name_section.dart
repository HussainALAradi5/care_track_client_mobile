import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/texts/identity_texts.dart';
import '../../../constants/texts/sign_up_texts.dart';
import '../../../controllers/auth/auth_controller.dart';
import '../../../enums/identity/user_type.dart';
import '../../../enums/ui/status_tone.dart';
import '../../../models/common/user_facing_error.dart';
import '../../../models/identity/own_identity.dart';
import '../../../models/identity/person_names.dart';
import '../../../models/ui/status_style.dart';
import '../../common/buttons/app_button.dart';
import '../../common/display/section_card.dart';
import '../../common/feedback/app_snack.dart';
import '../../common/status/status_chip.dart';
import '../name_fields.dart';

/// A patient's own names: theirs to correct until the hospital compared the ID card. Staff keep the name their employer
/// entered.
class OwnNameSection extends ConsumerWidget {
  const OwnNameSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authControllerProvider).value;
    if (user == null || user.userType != UserType.patient) return const SizedBox.shrink();
    final identity = user.identity;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.medium),
      child: SectionCard(
        title: IdentityTexts.nameTitle,
        icon: Icons.badge_outlined,
        hint: identity.canChangeName ? IdentityTexts.nameHint : IdentityTexts.nameLocked,
        children: [identity.canChangeName ? _NameForm(identity.names) : _CheckedCard(identity)],
      ),
    );
  }
}

class _CheckedCard extends StatelessWidget {
  const _CheckedCard(this.identity);

  final OwnIdentity identity;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: AppSpacing.small,
    runSpacing: AppSpacing.small,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      StatusChip(
        status: StatusStyle(
          label: IdentityTexts.cardChecked,
          tone: StatusTone.success,
          icon: Icons.verified_user_outlined,
        ),
      ),
      if (identity.cprEnd case final end?) Text(IdentityTexts.cprEnd(end)),
    ],
  );
}

class _NameForm extends ConsumerStatefulWidget {
  const _NameForm(this.names);

  final PersonNames names;

  @override
  ConsumerState<_NameForm> createState() => _NameFormState();
}

class _NameFormState extends ConsumerState<_NameForm> {
  late var _names = widget.names;
  var _tried = false;

  Future<void> _save() async {
    setState(() => _tried = true);
    if (!_names.isComplete) throw UserFacingError(SignUpTexts.missing);
    await ref.read(authControllerProvider.notifier).saveName(_names);
    if (mounted) AppSnack.success(context, IdentityTexts.nameSaved);
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      NameFields(names: _names, tried: _tried, onChanged: (names) => setState(() => _names = names)),
      const SizedBox(height: AppSpacing.medium),
      AppButton(label: IdentityTexts.nameSave, icon: Icons.check_rounded, expand: true, onPressed: _save),
      const SizedBox(height: AppSpacing.small),
      Text(IdentityTexts.bringCard, style: Theme.of(context).textTheme.bodySmall),
    ],
  );
}
