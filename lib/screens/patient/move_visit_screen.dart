import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../constants/app_spacing.dart';
import '../../constants/route_paths.dart';
import '../../constants/texts/booking_texts.dart';
import '../../constants/texts/move_texts.dart';
import '../../controllers/care/booking_options_controller.dart';
import '../../controllers/care/my_appointment_controller.dart';
import '../../controllers/ui/clock_controller.dart';
import '../../models/care/appointment.dart';
import '../../utilities/care/visit_place.dart';
import '../../utilities/time/dates.dart';
import '../../widgets/care/book/review_row.dart';
import '../../widgets/care/move/move_form.dart';
import '../../widgets/common/feedback/async_body.dart';
import '../../widgets/common/feedback/empty_state.dart';
import '../../widgets/layout/patient_page.dart';

/// The patient asks for another time for a visit: the visit as it is now, then the open times.
class MoveVisitScreen extends ConsumerWidget {
  const MoveVisitScreen({super.key, required this.appointmentId});

  final String appointmentId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final visit = myAppointmentProvider(appointmentId);
    return PatientPage(
      title: MoveTexts.title,
      onRefresh: () async {
        ref.invalidate(bookingOptionsProvider);
        ref.invalidate(visit);
      },
      child: AsyncBody(
        value: ref.watch(visit),
        onRetry: () => ref.invalidate(visit),
        data: (found) => found == null ? const SizedBox.shrink() : _body(context, found, ref.watch(nowProvider)),
      ),
    );
  }

  Widget _body(BuildContext context, Appointment visit, DateTime now) {
    final move = visit.moveRequest;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(MoveTexts.subtitle, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: AppSpacing.medium),
        ReviewRow(icon: Icons.person_rounded, label: BookingTexts.stepClinician, value: clinicianLabel(visit)),
        ReviewRow(
          icon: Icons.event_rounded,
          label: MoveTexts.now,
          value: visitTime(
            visit.startsAt,
            visit.endsAt,
            utcOffsetMinutes: visit.utcOffsetMinutes,
            timeZone: visit.timeZone,
          ),
        ),
        const SizedBox(height: AppSpacing.medium),
        if (move == null && visit.canChangeAt(now))
          MoveForm(visit: visit)
        else
          EmptyState(
            icon: Icons.event_busy_rounded,
            title: MoveTexts.notMovable,
            hint: move == null
                ? MoveTexts.notMovableHint
                : MoveTexts.asked(
                    visitTime(move.startsAt, null, utcOffsetMinutes: move.utcOffsetMinutes, timeZone: visit.timeZone),
                  ),
            action: OutlinedButton(onPressed: () => context.go(RoutePaths.visits), child: Text(MoveTexts.keep)),
          ),
      ],
    );
  }
}
