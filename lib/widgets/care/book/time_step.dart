import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../controllers/care/booking_draft_controller.dart';
import '../../../controllers/care/booking_options_controller.dart';
import '../../../controllers/ui/clock_controller.dart';
import '../../common/feedback/async_body.dart';
import '../slot_picker.dart';

/// Step 3: day, length and start time.
class TimeStep extends ConsumerWidget {
  const TimeStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(bookingDraftProvider);
    final controller = ref.read(bookingDraftProvider.notifier);
    return AsyncBody(
      value: ref.watch(bookingOptionsProvider),
      skeletonRows: 3,
      onRetry: () => ref.invalidate(bookingOptionsProvider),
      data: (options) => options == null
          ? const SizedBox.shrink()
          : SlotPicker(
              options: options,
              day: draft.day,
              durationMinutes: draft.durationMinutes,
              selected: draft.slot,
              now: ref.watch(nowProvider),
              onDay: controller.chooseDay,
              onDuration: controller.chooseDuration,
              onSlot: controller.chooseSlot,
            ),
    );
  }
}
