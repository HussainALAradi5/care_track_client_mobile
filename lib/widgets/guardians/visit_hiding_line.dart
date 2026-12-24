import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_spacing.dart';
import '../../constants/family_rules.dart';
import '../../constants/texts/guardian_texts.dart';
import '../../controllers/guardians/visit_hiding_controller.dart';
import '../../enums/ui/button_variant.dart';
import '../../models/guardians/visit_hiding.dart';
import '../../models/ui/confirm_config.dart';
import '../common/buttons/app_button.dart';
import '../common/feedback/app_snack.dart';
import '../common/feedback/async_body.dart';
import '../common/feedback/confirm_sheet.dart';
import '../common/feedback/reason_sheet.dart';

/// Whether the guardians see this visit, and for the responsible doctor the button that changes it.
class VisitHidingLine extends ConsumerWidget {
  const VisitHidingLine({super.key, required this.appointmentId});

  final String appointmentId;

  Future<void> _hide(BuildContext context, WidgetRef ref) async {
    final config = ConfirmConfig(
      title: GuardianTexts.hideTitle,
      message: GuardianTexts.hideMessage,
      confirmLabel: GuardianTexts.hide,
      danger: true,
    );
    final reason = await showReasonSheet(
      context,
      config,
      reasonLabel: GuardianTexts.hideReason,
      maxLength: FamilyRules.reasonMax,
    );
    if (reason == null) return;
    await ref.read(visitHidingProvider(appointmentId).notifier).hide(reason);
    if (context.mounted) AppSnack.success(context, GuardianTexts.hiddenDone);
  }

  Future<void> _show(BuildContext context, WidgetRef ref) async {
    final config = ConfirmConfig(
      title: GuardianTexts.showTitle,
      message: GuardianTexts.showMessage,
      confirmLabel: GuardianTexts.show,
    );
    if (!await showConfirmSheet(context, config)) return;
    await ref.read(visitHidingProvider(appointmentId).notifier).show();
    if (context.mounted) AppSnack.success(context, GuardianTexts.shown);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => AsyncBody<VisitHiding?>(
    value: ref.watch(visitHidingProvider(appointmentId)),
    skeletonRows: 1,
    onRetry: () => ref.invalidate(visitHidingProvider(appointmentId)),
    data: (hiding) {
      if (hiding == null) return const SizedBox.shrink();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (hiding.isHidden) ...[
            const SizedBox(height: AppSpacing.small),
            Row(
              children: [
                Icon(Icons.visibility_off_rounded, color: Theme.of(context).colorScheme.error),
                const SizedBox(width: AppSpacing.small),
                Expanded(child: Text(GuardianTexts.hidden(hiding.reason ?? ''))),
              ],
            ),
          ],
          if (hiding.canChange) ...[
            const SizedBox(height: AppSpacing.small),
            AppButton(
              label: hiding.isHidden ? GuardianTexts.show : GuardianTexts.hide,
              icon: hiding.isHidden ? Icons.visibility_rounded : Icons.visibility_off_rounded,
              variant: ButtonVariant.outlined,
              onPressed: () => hiding.isHidden ? _show(context, ref) : _hide(context, ref),
            ),
          ],
        ],
      );
    },
  );
}
