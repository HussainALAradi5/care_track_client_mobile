import 'package:flutter/material.dart';

/// A line with an icon under a step of the booking: a note, or something the person has to know first.
class BookingNote extends StatelessWidget {
  const BookingNote({super.key, required this.icon, required this.text, this.strong = false});

  final IconData icon;
  final String text;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = strong ? scheme.onSurface : scheme.onSurfaceVariant;
    return Semantics(
      liveRegion: strong,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                text,
                style: TextStyle(color: color, fontWeight: strong ? FontWeight.w700 : null),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
