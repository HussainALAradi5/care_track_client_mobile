import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/texts/booking_texts.dart';
import '../../../constants/texts/move_texts.dart';
import '../../../controllers/care/booking_draft_controller.dart';
import '../../../controllers/care/free_times_controller.dart';
import '../../../controllers/ui/clock_controller.dart';
import '../../../utilities/time/dates.dart';
import '../../common/feedback/async_body.dart';
import '../slots/slot_picker.dart';
import 'review_row.dart';

/// Step 3: day, length and start time with the chosen doctor.
class TimeStep extends ConsumerWidget {
  const TimeStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(bookingDraftProvider);
    final controller = ref.read(bookingDraftProvider.notifier);
    final doctor = draft.doctor;
    if (doctor == null) return const SizedBox.shrink();
    final provider = freeTimesProvider((doctorId: doctor.id, movedId: null));
    final slot = draft.slot;
    return AsyncBody(
      value: ref.watch(provider),
      skeletonRows: 3,
      onRetry: () => ref.invalidate(provider),
      data: (times) => times == null
          ? const SizedBox.shrink()
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SlotPicker(
                  times: times,
                  day: draft.day,
                  durationMinutes: draft.durationMinutes,
                  filter: draft.filter,
                  selected: slot,
                  now: ref.watch(nowProvider),
                  onDay: controller.chooseDay,
                  onDuration: controller.chooseDuration,
                  onFilter: controller.chooseFilter,
                  onSlot: controller.chooseSlot,
                  onNext: controller.chooseNext,
                ),
                const SizedBox(height: AppSpacing.medium),
                ReviewRow(
                  icon: Icons.schedule_rounded,
                  label: BookingTexts.yourChoice,
                  value: slot == null ? MoveTexts.chooseTime : slotTime(slot, times.options.timeZone),
                ),
              ],
            ),
    );
  }
}
