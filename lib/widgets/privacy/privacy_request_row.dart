import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../../constants/status_styles.dart';
import '../../constants/texts/privacy_texts.dart';
import '../../enums/privacy/privacy_request_status.dart';
import '../../enums/ui/button_variant.dart';
import '../../models/privacy/privacy_request.dart';
import '../../utilities/time/dates.dart';
import '../common/buttons/app_button.dart';
import '../common/status/status_chip.dart';

/// One of the person's privacy requests: what was asked, by when it is answered, and the answer.
class PrivacyRequestRow extends StatelessWidget {
  const PrivacyRequestRow({super.key, required this.request, required this.onWithdraw});

  final PrivacyRequest request;
  final Future<void> Function() onWithdraw;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant);
    final r = request;
    return Card(
      child: Padding(
        padding: AppSpacing.card,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(child: Text(PrivacyTexts.kinds[r.kind]!, style: theme.textTheme.titleSmall)),
                const SizedBox(width: AppSpacing.small),
                StatusChip(
                  status: r.outcome == null
                      ? StatusStyles.privacyRequest[r.status]!
                      : StatusStyles.privacyOutcome[r.outcome]!,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.small),
            Text(r.details, style: theme.textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.small),
            Text(PrivacyTexts.asked(r.organizationName, shortDateTime(r.requestedAt.toLocal())), style: muted),
            if (r.status == PrivacyRequestStatus.waiting)
              Text(PrivacyTexts.due(shortDateTime(r.dueAt.toLocal())), style: muted),
            if (r.answer != null) ...[
              const Divider(height: AppSpacing.xLarge),
              Text(r.answer!, style: theme.textTheme.bodyMedium),
              if (r.answeredByName != null) Text(PrivacyTexts.answeredBy(r.answeredByName!), style: muted),
              const SizedBox(height: AppSpacing.small),
              Text(PrivacyTexts.complain, style: muted),
            ],
            if (r.canWithdraw)
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: AppButton(label: PrivacyTexts.withdraw, variant: ButtonVariant.text, onPressed: onWithdraw),
              ),
          ],
        ),
      ),
    );
  }
}
