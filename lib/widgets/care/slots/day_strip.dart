import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../constants/motion.dart';
import '../../../constants/texts/booking_texts.dart';
import '../../../constants/texts/slot_texts.dart';
import '../../../models/care/booking_day.dart';

/// The days of one week with the number of free times; the chosen day fills, one without a free time is dim. A mark
/// says that the patient has something on that day.
class DayStrip extends StatefulWidget {
  const DayStrip({
    super.key,
    required this.days,
    required this.selected,
    required this.freeCounts,
    required this.ownDays,
    required this.onSelect,
  });

  final List<BookingDay> days;

  /// '2026-12-16'
  final String selected;

  /// For each of [days], in the same order.
  final List<int> freeCounts;

  /// The dates on which the patient has a visit or a waiting request.
  final Set<String> ownDays;
  final ValueChanged<String> onSelect;

  @override
  State<DayStrip> createState() => _DayStripState();
}

class _DayStripState extends State<DayStrip> {
  final _scroll = ScrollController();
  final _chosen = GlobalKey();

  @override
  void initState() {
    super.initState();
    _showChosen();
  }

  @override
  void didUpdateWidget(DayStrip old) {
    super.didUpdateWidget(old);
    if (old.selected != widget.selected) _showChosen();
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  /// The week is wider than the phone. Only the strip moves, never the page.
  void _showChosen() => WidgetsBinding.instance.addPostFrameCallback((_) {
    final day = _chosen.currentContext?.findRenderObject();
    if (day == null || !_scroll.hasClients) return;
    _scroll.position.ensureVisible(day, alignment: 0.5, duration: Motion.medium, curve: Motion.standard);
  });

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    controller: _scroll,
    scrollDirection: Axis.horizontal,
    child: Row(
      spacing: 8,
      children: [for (var i = 0; i < widget.days.length; i++) _day(context, widget.days[i], widget.freeCounts[i])],
    ),
  );

  Widget _day(BuildContext context, BookingDay day, int free) {
    final scheme = Theme.of(context).colorScheme;
    final date = DateTime.parse(day.date);
    final active = day.date == widget.selected;
    final ink = active
        ? scheme.onPrimary
        : free > 0
        ? scheme.onSurface
        : scheme.onSurfaceVariant;
    final small = TextStyle(fontSize: 11, color: ink);
    return KeyedSubtree(
      key: active ? _chosen : ValueKey(day.date),
      child: Semantics(
        selected: active,
        button: true,
        child: GestureDetector(
          onTap: () => widget.onSelect(day.date),
          child: AnimatedContainer(
            duration: Motion.medium,
            curve: Motion.standard,
            constraints: const BoxConstraints(minWidth: 72),
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
            decoration: BoxDecoration(
              color: active
                  ? scheme.primary
                  : free > 0
                  ? scheme.surfaceContainerLowest
                  : scheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: active ? scheme.primary : scheme.outlineVariant),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 3,
                  children: [
                    Text(DateFormat.E().format(date).toUpperCase(), style: small),
                    if (widget.ownDays.contains(day.date))
                      Icon(Icons.event_rounded, size: 13, color: ink, semanticLabel: SlotTexts.hasOwn),
                  ],
                ),
                Text(
                  '${date.day}',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: ink),
                ),
                Text(DateFormat.MMM().format(date), style: small),
                Text(
                  day.closed
                      ? BookingTexts.closedDay
                      : free > 0
                      ? SlotTexts.free(free)
                      : SlotTexts.noneFree,
                  style: small.copyWith(fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
