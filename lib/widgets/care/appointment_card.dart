import 'package:flutter/material.dart';

import '../../constants/status_styles.dart';
import '../../constants/texts/appointment_texts.dart';
import '../../constants/texts/booking_texts.dart';
import '../../constants/texts/move_texts.dart';
import '../../constants/texts/my_visit_texts.dart';
import '../../enums/ui/button_variant.dart';
import '../../models/care/appointment.dart';
import '../../utilities/billing/price_label.dart';
import '../../utilities/time/dates.dart';
import '../../enums/ui/avatar_tone.dart';
import '../common/buttons/app_button.dart';
import '../common/display/avatar.dart';
import '../common/progress/countdown_meter.dart';
import '../common/status/status_chip.dart';
import '../../utilities/care/visit_place.dart';
import 'visit_place.dart';

/// One appointment: when, with whom (the doctor's or nurse's title on their name) and where (hospital, department
/// and room badges). While scheduled, a draining meter shows how long free cancellation stays open
/// (the server's stored deadline); moving and cancelling disappear once the window has closed.
class AppointmentCard extends StatelessWidget {
  const AppointmentCard({
    super.key,
    required this.appointment,
    required this.now,
    this.highlight = false,
    this.onCancel,
    this.onMove,
    this.onWithdrawMove,
    this.onOpenMoved,
    this.onOpen,
    this.onBookAgain,
  });

  final Appointment appointment;
  final DateTime now;
  final bool highlight;
  final Future<void> Function()? onCancel;

  /// Opens the page to ask for another time; null hides it.
  final VoidCallback? onMove;

  /// Withdraws the open request for another time; null hides it.
  final Future<void> Function()? onWithdrawMove;

  /// Opens the visit that replaced this one.
  final VoidCallback? onOpenMoved;

  /// Opens what happened at the visit; null hides it.
  final VoidCallback? onOpen;

  /// Starts a new booking from a visit that the hospital cancelled; null hides it.
  final VoidCallback? onBookAgain;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final a = appointment;
    final onCard = highlight ? scheme.onPrimary : null;
    final canCancel = a.canChangeAt(now) && onCancel != null;
    final canMove = a.canChangeAt(now) && a.moveRequest == null && onMove != null;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: highlight ? scheme.primary : scheme.surfaceContainerLowest,
        border: highlight ? null : Border.all(color: scheme.outlineVariant),
        boxShadow: highlight
            ? [BoxShadow(color: scheme.primary.withValues(alpha: 0.3), blurRadius: 18, offset: const Offset(0, 8))]
            : null,
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Avatar(icon: Icons.medical_services_rounded, tone: highlight ? AvatarTone.inverse : AvatarTone.primary),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      visitTime(a.startsAt, a.endsAt, utcOffsetMinutes: a.utcOffsetMinutes, timeZone: a.timeZone),
                      style: theme.textTheme.titleSmall?.copyWith(color: onCard),
                    ),
                    Text(
                      a.clinicianName.isNotEmpty ? clinicianLabel(a) : a.code,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: onCard?.withValues(alpha: 0.85) ?? scheme.onSurfaceVariant,
                      ),
                    ),
                    if (a.price case final price?)
                      Text(
                        priceToPay(price),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: onCard?.withValues(alpha: 0.85) ?? scheme.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
              StatusChip(status: StatusStyles.appointment[a.status]!),
            ],
          ),
          const SizedBox(height: 12),
          VisitPlace(appointment: a),
          if (a.cancellationAskedBy case final asker?) ...[
            const SizedBox(height: 12),
            Text(
              AppointmentTexts.cancelledByStaff(asker, a.cancellationReason ?? ''),
              style: theme.textTheme.bodySmall,
            ),
          ],
          if (a.cancelledByHospital) ...[
            const SizedBox(height: 12),
            Text(AppointmentTexts.closedByHospital(a.cancellationReason ?? ''), style: theme.textTheme.bodySmall),
            if (a.referralHospitalName case final other?)
              Text(BookingTexts.goInstead(other), style: theme.textTheme.bodySmall),
          ],
          if (onBookAgain != null && (a.cancelledByHospital || a.cancellationAskedBy != null))
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton.icon(
                onPressed: onBookAgain,
                icon: const Icon(Icons.event_available_rounded),
                label: Text(AppointmentTexts.bookAgain),
              ),
            ),
          if (a.movedTo case final moved?)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                onPressed: onOpenMoved,
                icon: const Icon(Icons.edit_calendar_rounded),
                label: Text(
                  MoveTexts.movedTo(
                    visitTime(moved, null, utcOffsetMinutes: a.movedToUtcOffsetMinutes, timeZone: a.timeZone),
                  ),
                ),
              ),
            ),
          if (a.moveRequest case final move? when a.scheduled) ...[
            const SizedBox(height: 12),
            Text(
              MoveTexts.asked(
                visitTime(move.startsAt, null, utcOffsetMinutes: move.utcOffsetMinutes, timeZone: a.timeZone),
              ),
              style: theme.textTheme.bodyMedium?.copyWith(color: onCard, fontWeight: FontWeight.w600),
            ),
            if (onWithdrawMove != null)
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: AppButton(label: MoveTexts.withdraw, variant: ButtonVariant.text, onPressed: onWithdrawMove),
              ),
          ],
          if (a.scheduled) ...[
            const SizedBox(height: 16),
            CountdownMeter(
              opensAt: a.createdAt,
              closesAt: a.cancellationDeadlineAt,
              label: AppointmentTexts.cancelWindow,
              closedLabel: AppointmentTexts.cancelWindowClosed,
              onColor: onCard,
            ),
          ],
          if (onOpen != null)
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton.icon(
                onPressed: onOpen,
                icon: const Icon(Icons.description_outlined),
                label: Text(MyVisitTexts.open),
              ),
            ),
          if (canCancel || canMove)
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Theme(
                  data: highlight
                      ? theme.copyWith(
                          textButtonTheme: TextButtonThemeData(
                            style: TextButton.styleFrom(foregroundColor: scheme.onPrimary),
                          ),
                        )
                      : theme,
                  child: Wrap(
                    spacing: 8,
                    children: [
                      if (canMove) TextButton(onPressed: onMove, child: Text(MoveTexts.move)),
                      if (canCancel)
                        AppButton(label: AppointmentTexts.cancel, variant: ButtonVariant.text, onPressed: onCancel),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
