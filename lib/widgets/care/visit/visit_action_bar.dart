import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/error_codes.dart';
import '../../../constants/texts/prescription_texts.dart';
import '../../../constants/texts/visit_texts.dart';
import '../../../controllers/auth/auth_controller.dart';
import '../../../controllers/care/visit_controller.dart';
import '../../../controllers/identity/staff_context_controller.dart';
import '../../../controllers/pharmacy/visit_prescriptions_controller.dart';
import '../../../controllers/ui/clock_controller.dart';
import '../../../controllers/workforce/my_rooms_controller.dart';
import '../../../enums/care/visit_step.dart';
import '../../../models/care/visit.dart';
import '../../../models/workforce/my_room_coverage.dart';
import '../../../utilities/care/visit_actions.dart';
import '../../../utilities/care/visit_room.dart';
import '../../../utilities/care/visit_step.dart';
import '../../../utilities/http/error_message.dart';
import '../../common/buttons/app_button.dart';
import '../../common/feedback/app_snack.dart';
import '../../common/feedback/form_sheet.dart';
import '../../pharmacy/prescribe/prescribe_form.dart';
import 'finish_visit_sheet.dart';

/// The one main action of the visit's current step, fixed under the page; nothing where the step has none.
class VisitActionBar extends ConsumerWidget {
  const VisitActionBar({super.key, required this.appointmentId, required this.visit});

  final String appointmentId;
  final Visit visit;

  Future<void> _enter(BuildContext context, WidgetRef ref, MyRoomCoverage room) async {
    await ref.read(myRoomsProvider.notifier).checkIn(room);
    if (context.mounted) AppSnack.success(context, VisitTexts.checkedIn(room.roomName));
  }

  Future<void> _start(BuildContext context, WidgetRef ref, MyRoomCoverage room) async {
    await ref.read(visitProvider(appointmentId).notifier).start(room.roomId);
    if (context.mounted) AppSnack.success(context, VisitTexts.started);
  }

  Future<void> _finish(BuildContext context) async {
    final sent = await showFormSheet(context, FinishVisitSheet(appointmentId: appointmentId));
    if (sent && context.mounted) AppSnack.success(context, VisitTexts.finished);
  }

  /// A refusal reloads the visit, which may move the step on and take the button away; its reason still shows.
  void _refused(BuildContext context, Object error) {
    if (context.mounted) AppSnack.error(context, error);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rooms = ref.watch(myRoomsProvider).value;
    final now = ref.watch(nowProvider);
    final room = currentRoom(rooms ?? const [], now);
    final next = nextRoom(rooms ?? const [], now);
    final step = visitStepOf(appointment: visit.status, session: visit.session?.status, inRoom: room != null);
    final actions = visitActionsOf(
      visit,
      hospital: ref.watch(selectedStaffHospitalProvider),
      userId: ref.watch(signedInUserIdProvider),
    );
    // The next step after finishing; once something is prescribed, the Prescriptions section is enough.
    final prescribed = actions.prescribe ? ref.watch(visitPrescriptionsProvider(visit.session!.id)).value : null;
    final nothingPrescribed = prescribed != null && prescribed.isLoaded && prescribed.items.isEmpty;
    final children = switch (step) {
      VisitStep.notArrived => const [Text(VisitTexts.patientNotArrived, textAlign: TextAlign.center)],
      VisitStep.enterRoom when actions.start && rooms != null => [
        if (next == null)
          const Text(VisitTexts.noRoom, textAlign: TextAlign.center)
        else ...[
          if (!next.clockedIn) ...[
            Text(messageForCode(ErrorCodes.staffClockInRequired), textAlign: TextAlign.center),
            const SizedBox(height: AppSpacing.small),
          ],
          AppButton(
            key: const ValueKey(VisitStep.enterRoom),
            label: VisitTexts.checkIn(next.roomName),
            icon: Icons.meeting_room_rounded,
            expand: true,
            onPressed: () => _enter(context, ref, next),
            onError: (error) => _refused(context, error),
          ),
        ],
      ],
      VisitStep.ready when actions.start => [
        AppButton(
          key: const ValueKey(VisitStep.ready),
          label: VisitTexts.start,
          icon: Icons.play_arrow_rounded,
          expand: true,
          onPressed: () => _start(context, ref, room!),
          onError: (error) => _refused(context, error),
        ),
      ],
      VisitStep.inProgress when actions.finish => [
        FilledButton.icon(
          onPressed: () => _finish(context),
          icon: const Icon(Icons.task_alt_rounded),
          label: const Text(VisitTexts.finish),
        ),
      ],
      VisitStep.finished when nothingPrescribed => [
        FilledButton.icon(
          onPressed: () => openPrescribeForm(context, appointmentId: appointmentId, patientId: visit.patientId),
          icon: const Icon(Icons.medication_rounded),
          label: const Text(PrescriptionTexts.prescribe),
        ),
      ],
      _ => const <Widget>[],
    };
    if (children.isEmpty) return const SizedBox.shrink();
    return Material(
      color: Theme.of(context).colorScheme.surfaceContainer,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: AppSpacing.card,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        ),
      ),
    );
  }
}
