import 'package:flutter/material.dart';

import '../../../constants/scheduling.dart';
import '../../../constants/texts/booking_texts.dart';
import '../../../constants/texts/slot_texts.dart';
import '../../../enums/care/slot_filter.dart';
import '../../../models/care/booking_day.dart';
import '../../../models/care/free_times.dart';
import '../../../models/care/time_slot.dart';
import '../../../utilities/time/dates.dart';
import '../../../utilities/time/slots.dart';
import '../book/booking_note.dart';
import 'day_strip.dart';
import 'slot_grid.dart';
import 'week_bar.dart';

/// A week of the hospital's days with the number of free times, and the times of one day on the hospital's clock: only
/// those that can be booked, all of them with a word on the others, or the patient's own. It opens on the first day
/// with a free time.
class SlotPicker extends StatelessWidget {
  const SlotPicker({
    super.key,
    required this.times,
    required this.day,
    required this.durationMinutes,
    required this.filter,
    required this.selected,
    required this.now,
    required this.onDay,
    required this.onDuration,
    required this.onFilter,
    required this.onSlot,
    required this.onNext,
    this.currentStart,
  });

  final FreeTimes times;

  /// '2026-12-16'; null until the person picks one.
  final String? day;
  final int durationMinutes;
  final SlotFilter filter;
  final TimeSlot? selected;
  final DateTime now;

  /// Where the visit being moved is now.
  final DateTime? currentStart;
  final ValueChanged<String> onDay;
  final ValueChanged<int> onDuration;
  final ValueChanged<SlotFilter> onFilter;
  final ValueChanged<TimeSlot> onSlot;

  /// The earliest free time, with its day.
  final void Function(String day, TimeSlot slot) onNext;

  static bool _isFree(TimeSlot slot) => slot.isFree;

  @override
  Widget build(BuildContext context) {
    final options = times.options;
    final days = options.days;
    if (days.isEmpty) return BookingNote(icon: Icons.event_busy_rounded, text: SlotTexts.nothingAtAll);
    final byDay = [for (final d in days) daySlots(times, d, durationMinutes, now, currentStart: currentStart)];
    final free = [for (final slots in byDay) slots.where(_isFree).toList()];
    final firstFree = free.indexWhere((slots) => slots.isNotEmpty);
    final picked = days.indexWhere((d) => d.date == day);
    final at = picked >= 0 ? picked : (firstFree < 0 ? 0 : firstFree);
    final chosen = days[at];
    final week = at ~/ DateTime.daysPerWeek * DateTime.daysPerWeek;
    final weekEnd = (week + DateTime.daysPerWeek).clamp(0, days.length);
    final lists = {SlotFilter.free: free[at], SlotFilter.all: byDay[at], SlotFilter.mine: ownSlots(times, chosen, now)};
    final shown = lists[filter]!;
    final zone = otherZoneName(options.timeZone, chosen.utcOffsetMinutes, byDay[at].firstOrNull?.startsAt ?? now);

    /// Opens the first day of the week from [start] on with a free time.
    void openWeek(int start) {
      final end = (start + DateTime.daysPerWeek).clamp(0, days.length);
      final open = free.indexWhere((slots) => slots.isNotEmpty, start);
      onDay(days[open >= 0 && open < end ? open : start].date);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WeekBar(
          title: dayRange(DateTime.parse(days[week].date), DateTime.parse(days[weekEnd - 1].date)),
          onBefore: week == 0 ? null : () => openWeek(week - DateTime.daysPerWeek),
          onAfter: weekEnd == days.length ? null : () => openWeek(weekEnd),
        ),
        const SizedBox(height: 8),
        DayStrip(
          days: days.sublist(week, weekEnd),
          selected: chosen.date,
          freeCounts: [for (final slots in free.sublist(week, weekEnd)) slots.length],
          ownDays: {
            for (final d in days.sublist(week, weekEnd))
              if (ownSlots(times, d, now).isNotEmpty) d.date,
          },
          onSelect: onDay,
        ),
        if (zone != null) BookingNote(icon: Icons.public_rounded, text: BookingTexts.zoneNote(zone), strong: true),
        const SizedBox(height: 16),
        Text(BookingTexts.duration, style: Theme.of(context).textTheme.labelLarge),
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
        Wrap(
          spacing: 8,
          children: [
            for (final MapEntry(key: name, value: slots) in lists.entries)
              ChoiceChip(
                label: Text(SlotTexts.filter(name, slots.length)),
                selected: filter == name,
                showCheckmark: false,
                onSelected: (_) => onFilter(name),
              ),
          ],
        ),
        if (firstFree >= 0)
          TextButton.icon(
            onPressed: () => onNext(days[firstFree].date, free[firstFree].first),
            icon: const Icon(Icons.bolt_rounded),
            label: Text(SlotTexts.next),
          ),
        if (shown.isNotEmpty)
          SlotGrid(slots: shown, selected: selected, onSlot: onSlot)
        else
          ..._nothing(chosen, hasFree: firstFree >= 0),
      ],
    );
  }

  List<Widget> _nothing(BookingDay chosen, {required bool hasFree}) => [
    if (chosen.closed)
      BookingNote(icon: Icons.event_busy_rounded, text: BookingTexts.closed(chosen.closedReason ?? '')),
    if (chosen.referralHospitalName case final other?)
      BookingNote(icon: Icons.local_hospital_rounded, text: BookingTexts.goInstead(other)),
    if (!chosen.closed || !hasFree)
      BookingNote(
        icon: Icons.event_busy_rounded,
        text: filter == SlotFilter.mine
            ? SlotTexts.nothingMine
            : hasFree
            ? SlotTexts.nothingFree
            : SlotTexts.nothingAtAll,
      ),
  ];
}
