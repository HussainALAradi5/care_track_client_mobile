import 'package:flutter/material.dart';

import '../../constants/texts/move_texts.dart';
import '../../enums/ui/status_tone.dart';
import '../../models/care/booking.dart';
import '../../models/ui/status_style.dart';
import '../../utilities/time/dates.dart';
import '../common/status/status_chip.dart';

/// Marks a request that moves a visit, with the time the visit has now; nothing for an ordinary request.
class MoveLine extends StatelessWidget {
  const MoveLine({super.key, required this.booking});

  final Booking booking;

  @override
  Widget build(BuildContext context) {
    final from = booking.movesFrom;
    if (from == null) return const SizedBox.shrink();
    final time = visitTime(from, null, utcOffsetMinutes: booking.movesFromUtcOffsetMinutes, timeZone: booking.timeZone);
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Wrap(
        spacing: 8,
        runSpacing: 4,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          StatusChip(
            status: StatusStyle(label: MoveTexts.move, tone: StatusTone.info, icon: Icons.edit_calendar_rounded),
          ),
          Text(MoveTexts.from(time), style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
