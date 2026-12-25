import 'package:flutter/material.dart';

import '../../constants/scheduling.dart';
import '../../constants/texts/booking_texts.dart';
import '../../models/care/booking_options.dart';
import '../../models/care/time_slot.dart';
import '../../utilities/time/dates.dart';
import '../../utilities/time/slots.dart';
import '../common/motion/fade_slide_in.dart';
import 'book/booking_note.dart';
import 'day_strip.dart';
import 'slot_chip.dart';

/// The hospital's coming days, a length choice and a grid of start times inside its opening hours, all on the
/// hospital's clock. Past times stay visible but disabled; a closed day says why. It opens on the first day with a
/// free time.
class SlotPicker extends StatelessWidget {
  const SlotPicker({
    super.key,
    required this.options,
    required this.day,
    required this.durationMinutes,
    required this.selected,
    required this.now,
    required this.onDay,
    required this.onDuration,
    required this.onSlot,
  });

  final BookingOptions options;

  /// '2026-12-16'; null until the person picks one.
  final String? day;
  final int durationMinutes;
  final TimeSlot? selected;
  final DateTime now;
  final ValueChanged<String> onDay;
  final ValueChanged<int> onDuration;
  final ValueChanged<TimeSlot> onSlot;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final days = options.days;
    if (days.isEmpty) return BookingNote(icon: Icons.event_busy_rounded, text: BookingTexts.noOpenTimes);
    bool isFree(List<TimeSlot> slots) => slots.any((s) => !s.past);
    final byDay = [for (final d in days) daySlots(options, d, durationMinutes, now)];
    final firstFree = byDay.indexWhere(isFree);
    final picked = days.indexWhere((d) => d.date == day);
    final at = picked >= 0 ? picked : (firstFree < 0 ? 0 : firstFree);
    final (chosen, slots) = (days[at], byDay[at]);
    final zone = otherZoneName(options.timeZone, chosen.utcOffsetMinutes, slots.firstOrNull?.startsAt ?? now);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DayStrip(days: days, selected: chosen.date, onSelect: onDay),
        if (zone != null) BookingNote(icon: Icons.public_rounded, text: BookingTexts.zoneNote(zone), strong: true),
        const SizedBox(height: 16),
        Text(BookingTexts.duration, style: theme.textTheme.labelLarge),
        const SizedBox(height: 8),
        SegmentedButton<int>(
          showSelectedIcon: false,
          segments: [
            for (final m in Scheduling.durationOptions) ButtonSegment(value: m, label: Text(BookingTexts.minutes(m))),
          ],
          selected: {durationMinutes},
          onSelectionChanged: (value) => onDuration(value.first),
        ),
        const SizedBox(height: 16),
        if (!isFree(slots)) ...[
          if (chosen.closed)
            BookingNote(icon: Icons.event_busy_rounded, text: BookingTexts.closed(chosen.closedReason ?? ''))
          else if (firstFree >= 0)
            BookingNote(icon: Icons.event_busy_rounded, text: BookingTexts.noSlots),
          if (chosen.referralHospitalName case final other?)
            BookingNote(icon: Icons.local_hospital_rounded, text: BookingTexts.goInstead(other)),
          if (firstFree < 0) BookingNote(icon: Icons.event_busy_rounded, text: BookingTexts.noOpenTimes),
        ] else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var i = 0; i < slots.length; i++)
                FadeSlideIn(
                  key: ValueKey('${chosen.date}-$durationMinutes-$i'),
                  index: i,
                  child: SlotChip(
                    slot: slots[i],
                    selected: selected?.startsAt == slots[i].startsAt,
                    onTap: () => onSlot(slots[i]),
                  ),
                ),
            ],
          ),
      ],
    );
  }
}
