import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/texts/reminder_texts.dart';
import '../../../controllers/notifications/reminder_permission_controller.dart';

/// On My profile: whether this phone shows visit reminders, with a way to turn them on. Nothing where it can't.
class ReminderStatus extends ConsumerWidget {
  const ReminderStatus({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAllowed = ref.watch(remindersAllowedProvider).value;
    if (isAllowed == null) return const SizedBox.shrink();
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(isAllowed ? Icons.notifications_active_rounded : Icons.notifications_off_rounded),
      title: Text(isAllowed ? ReminderTexts.statusOn : ReminderTexts.statusOff),
      trailing: isAllowed
          ? null
          : TextButton(onPressed: ref.read(reminderPermissionProvider).turnOn, child: Text(ReminderTexts.turnOn)),
    );
  }
}
