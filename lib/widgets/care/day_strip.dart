import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../constants/motion.dart';
import '../../constants/texts/booking_texts.dart';
import '../../models/care/booking_day.dart';

/// Horizontally scrolling day chips for the next bookable days; the chosen day lifts and fills, a closed one is dim.
class DayStrip extends StatelessWidget {
  const DayStrip({super.key, required this.days, required this.selected, required this.onSelect});

  final List<BookingDay> days;

  /// '2026-12-16'
  final String selected;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      height: 84,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: days.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final day = DateTime.parse(days[i].date);
          final closed = days[i].closed;
          final active = days[i].date == selected;
          final color = active ? scheme.onPrimary : scheme.onSurface;
          return Semantics(
            selected: active,
            button: true,
            child: Opacity(
              opacity: closed && !active ? 0.55 : 1,
              child: GestureDetector(
                onTap: () => onSelect(days[i].date),
                child: AnimatedContainer(
                  duration: Motion.medium,
                  curve: Motion.standard,
                  width: 60,
                  margin: EdgeInsets.only(top: active ? 0 : 4, bottom: active ? 4 : 0),
                  decoration: BoxDecoration(
                    color: active ? scheme.primary : scheme.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: active ? scheme.primary : scheme.outlineVariant),
                    boxShadow: active
                        ? [
                            BoxShadow(
                              color: scheme.primary.withValues(alpha: 0.3),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ]
                        : null,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        DateFormat.E().format(day).toUpperCase(),
                        style: TextStyle(fontSize: 11, color: color.withValues(alpha: 0.8)),
                      ),
                      Text(
                        '${day.day}',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: color),
                      ),
                      Text(
                        closed ? BookingTexts.closedDay : DateFormat.MMM().format(day),
                        style: TextStyle(fontSize: 11, color: color.withValues(alpha: 0.8)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
