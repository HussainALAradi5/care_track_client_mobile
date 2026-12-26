import 'package:flutter/material.dart';

import '../../../constants/texts/slot_texts.dart';

/// '3 Jan – 9 Jan 2027' between the arrows to the week before and after; an arrow without a week is off.
class WeekBar extends StatelessWidget {
  const WeekBar({super.key, required this.title, required this.onBefore, required this.onAfter});

  final String title;
  final VoidCallback? onBefore;
  final VoidCallback? onAfter;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      IconButton(
        onPressed: onBefore,
        tooltip: SlotTexts.weekBefore,
        icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
      ),
      Expanded(
        child: Text(title, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleSmall),
      ),
      IconButton(
        onPressed: onAfter,
        tooltip: SlotTexts.weekAfter,
        icon: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
      ),
    ],
  );
}
