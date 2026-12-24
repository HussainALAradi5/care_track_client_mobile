import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_spacing.dart';
import '../../constants/privacy_rules.dart';
import '../../constants/texts/privacy_texts.dart';
import '../../controllers/privacy/my_privacy_requests_controller.dart';
import '../../dtos/privacy/create_privacy_request.dart';
import '../../enums/privacy/privacy_request_kind.dart';
import '../../models/privacy/privacy_notice.dart';
import '../common/buttons/app_button.dart';
import '../common/display/section_card.dart';
import '../common/feedback/app_snack.dart';

/// Asks an Organization about the person's own data. With only one to ask, it is not a question.
class PrivacyRequestForm extends ConsumerStatefulWidget {
  const PrivacyRequestForm({super.key, required this.organizations});

  final List<PrivacyNotice> organizations;

  @override
  ConsumerState<PrivacyRequestForm> createState() => _PrivacyRequestFormState();
}

class _PrivacyRequestFormState extends ConsumerState<PrivacyRequestForm> {
  final _details = TextEditingController();
  String? _chosen;
  PrivacyRequestKind? _kind;

  String? get _organizationId =>
      widget.organizations.length == 1 ? widget.organizations.single.organizationId : _chosen;

  @override
  void dispose() {
    _details.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    await ref
        .read(myPrivacyRequestsProvider.notifier)
        .ask(CreatePrivacyRequest(organizationId: _organizationId!, kind: _kind!, details: _details.text));
    if (!mounted) return;
    _details.clear();
    setState(() => _kind = null);
    AppSnack.success(context, PrivacyTexts.sent);
  }

  @override
  Widget build(BuildContext context) {
    final canSend = _organizationId != null && _kind != null && _details.text.trim().isNotEmpty;
    return SectionCard(
      icon: Icons.privacy_tip_outlined,
      title: PrivacyTexts.askTitle,
      children: [
        if (widget.organizations.length > 1) ...[
          DropdownButtonFormField<String>(
            initialValue: _chosen,
            isExpanded: true,
            decoration: const InputDecoration(labelText: PrivacyTexts.organization),
            items: [
              for (final organization in widget.organizations)
                DropdownMenuItem(value: organization.organizationId, child: Text(organization.organizationName)),
            ],
            onChanged: (id) => setState(() => _chosen = id),
          ),
          const SizedBox(height: AppSpacing.medium),
        ],
        DropdownButtonFormField<PrivacyRequestKind>(
          key: ValueKey(_kind),
          initialValue: _kind,
          isExpanded: true,
          decoration: const InputDecoration(labelText: PrivacyTexts.kind),
          items: [
            for (final entry in PrivacyTexts.kinds.entries)
              DropdownMenuItem(value: entry.key, child: Text(entry.value)),
          ],
          onChanged: (kind) => setState(() => _kind = kind),
        ),
        if (_kind == PrivacyRequestKind.stopUse) ...[
          const SizedBox(height: AppSpacing.small),
          const Text(PrivacyTexts.stopUseHint),
        ],
        const SizedBox(height: AppSpacing.medium),
        TextField(
          controller: _details,
          minLines: 2,
          maxLines: 5,
          maxLength: PrivacyRules.detailsMax,
          decoration: const InputDecoration(
            labelText: PrivacyTexts.details,
            helperText: PrivacyTexts.detailsHint,
            helperMaxLines: 2,
          ),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: AppSpacing.medium),
        AppButton(label: PrivacyTexts.send, icon: Icons.send_rounded, expand: true, onPressed: canSend ? _send : null),
      ],
    );
  }
}
