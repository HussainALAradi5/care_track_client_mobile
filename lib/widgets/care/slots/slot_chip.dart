import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../constants/motion.dart';
import '../../../constants/texts/slot_texts.dart';
import '../../../enums/care/slot_state.dart';
import '../../../models/care/time_slot.dart';

const _minHeight = 52.0;

/// One start time. The chosen one fills and says so; one that can't be chosen says why in a word.
class SlotChip extends StatelessWidget {
  const SlotChip({super.key, required this.slot, required this.selected, required this.onTap});

  final TimeSlot slot;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (fill, ink) = switch (slot.state) {
      _ when selected => (scheme.primary, scheme.onPrimary),
      SlotState.free => (scheme.surfaceContainerLowest, scheme.onSurface),
      SlotState.unavailable => (scheme.surfaceContainerHigh, scheme.onSurfaceVariant),
      _ => (scheme.secondaryContainer, scheme.onSecondaryContainer),
    };
    final badge = selected ? SlotTexts.selected : SlotTexts.badge(slot.state);
    final radius = BorderRadius.circular(14);
    return Semantics(
      button: true,
      enabled: slot.isFree,
      selected: selected,
      child: AnimatedContainer(
        duration: Motion.fast,
        constraints: const BoxConstraints(minHeight: _minHeight),
        decoration: BoxDecoration(
          color: fill,
          borderRadius: radius,
          border: Border.all(
            color: selected
                ? scheme.primary
                : slot.isFree
                ? scheme.outlineVariant
                : Colors.transparent,
          ),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: radius,
            onTap: slot.isFree ? onTap : null,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    DateFormat.Hm().format(slot.clock),
                    style: TextStyle(
                      color: ink,
                      fontWeight: slot.state == SlotState.unavailable ? FontWeight.w400 : FontWeight.w700,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  if (badge != null)
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (selected) Icon(Icons.check_rounded, size: 14, color: ink),
                          Text(
                            badge,
                            style: TextStyle(color: ink, fontSize: 11, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
