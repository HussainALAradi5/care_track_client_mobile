import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../constants/texts/guardian_texts.dart';
import '../../constants/texts/licence_texts.dart';
import '../../constants/texts/notification_texts.dart';
import '../../constants/texts/privacy_texts.dart';
import '../../controllers/notifications/notification_inbox_controller.dart';
import '../../controllers/notifications/notification_live_controller.dart';
import '../../controllers/notifications/notification_opener.dart';
import '../../controllers/notifications/unread_count_controller.dart';
import '../../enums/notifications/notification_link_type.dart';
import '../../models/notifications/app_notification.dart';
import '../../widgets/common/feedback/app_snack.dart';
import '../../widgets/common/feedback/paged_list.dart';
import '../../widgets/notifications/notification_tile.dart';

Map<NotificationLinkType, String> get _websiteOnly => {
  NotificationLinkType.privacyRequests: PrivacyTexts.answerOnWebsite,
  NotificationLinkType.guardianships: GuardianTexts.websiteOnly,
  NotificationLinkType.licences: LicenceTexts.websiteOnly,
};

/// The signed-in person's inbox: live while open, with the read state shared by their devices.
class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(notificationLiveProvider);
    final controller = ref.read(notificationInboxProvider.notifier);
    final unread = ref.watch(unreadCountProvider).value ?? 0;
    return Scaffold(
      appBar: AppBar(
        title: Text(NotificationTexts.title),
        actions: [
          if (unread > 0)
            IconButton(
              tooltip: NotificationTexts.markAllRead,
              onPressed: controller.markAllRead,
              icon: const Icon(Icons.done_all_rounded),
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: controller.refresh,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            PagedList<AppNotification>(
              value: ref.watch(notificationInboxProvider),
              idOf: (n) => n.id,
              emptyIcon: Icons.notifications_none_rounded,
              emptyTitle: NotificationTexts.empty,
              emptyHint: NotificationTexts.emptyHint,
              onRetry: controller.refresh,
              onLoadMore: controller.loadMore,
              itemBuilder: (n) => NotificationTile(notification: n, onTap: () => _open(context, ref, n)),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _open(BuildContext context, WidgetRef ref, AppNotification notification) async {
    // Taken first: news about a child switches the person, which closes this screen.
    final router = GoRouter.of(context);
    final path = await ref.read(notificationOpenerProvider).open(notification);
    if (path != null) {
      router.go(path);
    } else if (context.mounted) {
      final hint = _websiteOnly[notification.linkType];
      if (hint != null) AppSnack.success(context, hint);
    }
  }
}
