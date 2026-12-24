import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_spacing.dart';
import '../../constants/texts/privacy_texts.dart';
import '../../controllers/privacy/due_notices_controller.dart';
import '../../widgets/common/buttons/app_button.dart';
import '../../widgets/privacy/privacy_notice_view.dart';

/// The privacy notice a person has not read yet, before their first screen. Reading it lets the router move on.
class PrivacyNoticeScreen extends ConsumerWidget {
  const PrivacyNoticeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notices = ref.watch(dueNoticesProvider).value ?? const [];
    return Scaffold(
      appBar: AppBar(title: const Text(PrivacyTexts.noticeTitle), automaticallyImplyLeading: false),
      body: notices.isEmpty
          ? null
          : SingleChildScrollView(
              padding: AppSpacing.page,
              child: PrivacyNoticeView(notices: notices),
            ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: AppSpacing.card,
          child: AppButton(
            label: PrivacyTexts.read,
            icon: Icons.check_rounded,
            expand: true,
            onPressed: ref.read(dueNoticesProvider.notifier).markRead,
          ),
        ),
      ),
    );
  }
}
