import 'package:flutter/material.dart';

import '../../../constants/texts/reminder_texts.dart';
import '../../../controllers/notifications/reminder_permission_controller.dart';
import '../../../models/ui/confirm_config.dart';
import '../../common/feedback/confirm_sheet.dart';

/// Says why before the phone asks; whoever says "Not now" can turn reminders on in My profile.
Future<void> offerReminders(NavigatorState navigator, ReminderPermission permission) async {
  if (!await permission.takeOffer()) return;
  // A sheet opened over the page that is just being left would close together with it.
  await WidgetsBinding.instance.endOfFrame;
  if (!navigator.mounted) return;
  final config = ConfirmConfig(
    title: ReminderTexts.offerTitle,
    message: ReminderTexts.offerMessage,
    confirmLabel: ReminderTexts.offerAccept,
    keepLabel: ReminderTexts.offerDecline,
  );
  if (await showConfirmSheet(navigator.context, config)) await permission.turnOn();
}
