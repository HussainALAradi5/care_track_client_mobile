import 'package:flutter/material.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/status_styles.dart';
import '../../../constants/visit_place_styles.dart';
import '../../../models/care/visit.dart';
import '../../../models/ui/status_style.dart';
import '../../../utilities/care/visit_place.dart';
import '../../../utilities/time/dates.dart';
import '../../common/display/avatar.dart';
import '../../common/status/status_chip.dart';

/// Who the visit is with, when, where and where it stands.
class VisitHeader extends StatelessWidget {
  const VisitHeader({super.key, required this.visit});

  final Visit visit;

  /// The visit's own room once it has one, else the place its appointment plans.
  List<StatusStyle> _places() {
    final room = visit.session?.roomName;
    if (room != null) {
      return [StatusStyle(label: room, tone: VisitPlaceStyles.room.tone, icon: VisitPlaceStyles.room.icon)];
    }
    final appointment = visit.appointment;
    return appointment == null ? const [] : visitPlaceBadges(appointment);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appointment = visit.appointment;
    return Card(
      child: Padding(
        padding: AppSpacing.card,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Avatar(name: visit.patientName),
                const SizedBox(width: AppSpacing.medium),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        visit.patientName,
                        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      if (appointment != null)
                        Text(
                          visitTime(
                            appointment.startsAt,
                            appointment.endsAt,
                            utcOffsetMinutes: appointment.utcOffsetMinutes,
                            timeZone: appointment.timeZone,
                          ),
                          style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.medium),
            Wrap(
              spacing: AppSpacing.small,
              runSpacing: AppSpacing.small,
              children: [
                StatusChip(status: StatusStyles.appointment[visit.status]!),
                for (final place in _places()) StatusChip(status: place),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
