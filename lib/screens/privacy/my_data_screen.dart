import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../widgets/guardians/acting_bar.dart';
import '../../models/identity/enrolled_hospital.dart';
import '../../controllers/guardians/acting_controller.dart';
import '../../controllers/care/patient_context_controller.dart';
import '../../constants/app_spacing.dart';
import '../../constants/texts/privacy_texts.dart';
import '../../controllers/privacy/my_privacy_requests_controller.dart';
import '../../controllers/privacy/privacy_notices_controller.dart';
import '../../models/privacy/privacy_notice.dart';
import '../../models/privacy/privacy_request.dart';
import '../../models/ui/confirm_config.dart';
import '../../widgets/common/display/section_card.dart';
import '../../widgets/common/feedback/app_snack.dart';
import '../../widgets/common/feedback/async_body.dart';
import '../../widgets/common/feedback/confirm_sheet.dart';
import '../../widgets/common/feedback/paged_list.dart';
import '../../widgets/privacy/data_copy_section.dart';
import '../../widgets/privacy/privacy_notice_view.dart';
import '../../widgets/privacy/privacy_request_form.dart';
import '../../widgets/privacy/privacy_request_row.dart';

/// The signed-in person's rights: a copy of their data, requests about it, and the privacy notice.
class MyDataScreen extends ConsumerWidget {
  const MyDataScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final requests = ref.read(myPrivacyRequestsProvider.notifier);
    final child = ref.watch(childInCareProvider);
    return Scaffold(
      appBar: AppBar(title: Text(child == null ? PrivacyTexts.title : PrivacyTexts.titleOf(child.name))),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(privacyNoticesProvider);
          await requests.refresh();
        },
        child: ListView(
          padding: AppSpacing.page,
          children: [
            const ActingBar(),
            AsyncBody<List<PrivacyNotice>>(
              value: ref.watch(privacyNoticesProvider),
              onRetry: () => ref.invalidate(privacyNoticesProvider),
              data: (notices) => _sections(context, ref, notices),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sections(BuildContext context, WidgetRef ref, List<PrivacyNotice> own) {
    const gap = SizedBox(height: AppSpacing.medium);
    final child = ref.watch(childInCareProvider);
    // For a child: only the Organizations whose hospitals let the person act, and those hospitals.
    final notices = [
      for (final notice in own)
        if (child == null || child.organizationIds.contains(notice.organizationId)) notice,
    ];
    final hospitals = child == null
        ? [for (final notice in notices) ...notice.hospitals]
        : [
            for (final h in ref.watch(patientContextProvider).value?.hospitals ?? const <EnrolledHospital>[])
              (id: h.id, name: h.name),
          ];
    final requests = ref.read(myPrivacyRequestsProvider.notifier);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        gap,
        DataCopySection(hospitals: hospitals),
        if (notices.isNotEmpty) ...[
          gap,
          PrivacyRequestForm(organizations: notices),
          const SizedBox(height: AppSpacing.xLarge),
          Text(PrivacyTexts.mineTitle, style: Theme.of(context).textTheme.titleMedium),
          gap,
          PagedList<PrivacyRequest>(
            value: ref.watch(myPrivacyRequestsProvider),
            idOf: (r) => r.id,
            emptyIcon: Icons.privacy_tip_outlined,
            emptyTitle: PrivacyTexts.empty,
            emptyHint: PrivacyTexts.emptyHint,
            onRetry: requests.refresh,
            onLoadMore: requests.loadMore,
            itemBuilder: (r) => PrivacyRequestRow(request: r, onWithdraw: () => _withdraw(context, ref, r)),
          ),
          gap,
          SectionCard(
            icon: Icons.policy_outlined,
            title: PrivacyTexts.noticeTitle,
            children: [PrivacyNoticeView(notices: notices)],
          ),
        ],
      ],
    );
  }

  Future<void> _withdraw(BuildContext context, WidgetRef ref, PrivacyRequest request) async {
    const config = ConfirmConfig(
      title: PrivacyTexts.withdrawTitle,
      message: PrivacyTexts.withdrawBody,
      confirmLabel: PrivacyTexts.withdraw,
      danger: true,
    );
    if (!await showConfirmSheet(context, config)) return;
    await ref.read(myPrivacyRequestsProvider.notifier).withdraw(request);
    if (context.mounted) AppSnack.success(context, PrivacyTexts.withdrawn);
  }
}
