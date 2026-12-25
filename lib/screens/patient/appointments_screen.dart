import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../constants/route_paths.dart';
import '../../constants/scheduling.dart';
import '../../constants/texts/appointment_texts.dart';
import '../../constants/texts/booking_texts.dart';
import '../../constants/texts/move_texts.dart';
import '../../controllers/care/appointments_controller.dart';
import '../../controllers/ui/clock_controller.dart';
import '../../enums/care/appointment_status.dart';
import '../../models/care/appointment.dart';
import '../../models/ui/confirm_config.dart';
import '../../widgets/care/appointment_card.dart';
import '../../widgets/common/feedback/app_snack.dart';
import '../../widgets/common/feedback/confirm_sheet.dart';
import '../../widgets/common/feedback/paged_list.dart';
import '../../widgets/common/feedback/reason_sheet.dart';
import '../../widgets/layout/patient_page.dart';

/// Visits that have something to read: under way or finished.
const _started = {AppointmentStatus.inProgress, AppointmentStatus.completed};

/// Confirmed visits with the remaining free-cancellation time and cancel-with-reason; a started one opens its page.
class AppointmentsScreen extends ConsumerWidget {
  const AppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appointments = ref.watch(appointmentsProvider);
    final now = ref.watch(nowProvider);
    final controller = ref.read(appointmentsProvider.notifier);
    return PatientPage(
      title: AppointmentTexts.listTitle,
      onRefresh: controller.refresh,
      child: PagedList<Appointment>(
        value: appointments,
        idOf: (item) => item.id,
        emptyIcon: Icons.calendar_month_rounded,
        emptyTitle: AppointmentTexts.empty,
        emptyHint: AppointmentTexts.emptyHint,
        onRetry: controller.refresh,
        onLoadMore: controller.loadMore,
        itemBuilder: (item) => AppointmentCard(
          appointment: item,
          now: now,
          onCancel: () => _cancel(context, ref, item),
          onMove: () => context.push(RoutePaths.moveVisit(item.id)),
          onWithdrawMove: () => _withdrawMove(context, ref, item),
          onOpenMoved: () => context.push(RoutePaths.visit(item.movedToAppointmentId!)),
          onBookAgain: () => context.go(RoutePaths.book),
          onOpen: _started.contains(item.status) ? () => context.push(RoutePaths.visit(item.id)) : null,
        ),
      ),
    );
  }

  Future<void> _withdrawMove(BuildContext context, WidgetRef ref, Appointment appointment) async {
    final config = ConfirmConfig(
      title: MoveTexts.withdrawTitle,
      message: MoveTexts.withdrawBody,
      confirmLabel: MoveTexts.withdraw,
      danger: true,
    );
    if (!await showConfirmSheet(context, config)) return;
    await ref.read(appointmentsProvider.notifier).withdrawMove(appointment, appointment.moveRequest!);
    if (context.mounted) AppSnack.success(context, BookingTexts.cancelled);
  }

  Future<void> _cancel(BuildContext context, WidgetRef ref, Appointment appointment) async {
    final config = ConfirmConfig(
      title: AppointmentTexts.cancelTitle,
      message: appointment.moveRequest == null ? AppointmentTexts.cancelBody : MoveTexts.cancelBody,
      confirmLabel: AppointmentTexts.cancelConfirm,
      danger: true,
    );
    final reason = await showReasonSheet(
      context,
      config,
      reasonLabel: AppointmentTexts.cancelReason,
      maxLength: Scheduling.reasonMaxLength,
    );
    if (reason == null) return;
    await ref.read(appointmentsProvider.notifier).cancel(appointment, reason);
    if (context.mounted) AppSnack.success(context, AppointmentTexts.cancelled);
  }
}
