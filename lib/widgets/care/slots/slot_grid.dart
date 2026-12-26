import 'package:flutter/material.dart';

import '../../../constants/texts/slot_texts.dart';
import '../../../models/care/time_slot.dart';
import 'slot_chip.dart';

const _gap = 8.0;
const _minWidth = 80.0;

/// Start times under Morning, Afternoon and Evening on the hospital's clock, in as many even columns as fit.
class SlotGrid extends StatelessWidget {
  const SlotGrid({super.key, required this.slots, required this.selected, required this.onSlot});

  final List<TimeSlot> slots;
  final TimeSlot? selected;
  final ValueChanged<TimeSlot> onSlot;

  @override
  Widget build(BuildContext context) {
    final parts = <(String, List<TimeSlot>)>[];
    var from = 0;
    for (final (name, until) in SlotTexts.dayParts) {
      final part = [
        for (final slot in slots)
          if (slot.clock.hour >= from && slot.clock.hour < until) slot,
      ];
      if (part.isNotEmpty) parts.add((name, part));
      from = until;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (name, part) in parts) ...[
          Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 8),
            child: Text(name, style: Theme.of(context).textTheme.labelLarge),
          ),
          LayoutBuilder(
            builder: (context, box) {
              final columns = ((box.maxWidth + _gap) / (MediaQuery.textScalerOf(context).scale(_minWidth) + _gap))
                  .floor()
                  .clamp(1, 12);
              final width = ((box.maxWidth - _gap * (columns - 1)) / columns).floorToDouble();
              return Wrap(
                spacing: _gap,
                runSpacing: _gap,
                children: [
                  for (final slot in part)
                    SizedBox(
                      width: width,
                      child: SlotChip(
                        slot: slot,
                        selected: slot.isFree && (selected?.startsAt.isAtSameMomentAs(slot.startsAt) ?? false),
                        onTap: () => onSlot(slot),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ],
    );
  }
}
