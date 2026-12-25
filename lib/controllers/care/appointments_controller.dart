import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../dtos/care/move_visit_request.dart';
import '../../dtos/common/page_request.dart';
import '../../models/care/appointment.dart';
import '../../models/care/move_request.dart';
import '../../models/care/time_slot.dart';
import '../../models/common/page_result.dart';
import '../../models/common/paged_items.dart';
import '../core/service_providers.dart';
import '../notifications/visit_reminders_controller.dart';
import 'bookings_controller.dart';
import 'home_summary_controller.dart';
import 'hospital_paged_controller.dart';

class AppointmentsController extends HospitalPagedController<Appointment> {
  @override
  Future<PageResult<Appointment>> fetch(String hospitalId, PageRequest request) =>
      ref.read(appointmentServiceProvider).mine(hospitalId, request);

  Future<void> cancel(Appointment appointment, String reason) async {
    await ref.read(appointmentServiceProvider).cancel(appointment, reason);
    unawaited(ref.read(visitRemindersProvider.notifier).sync());
    await refresh();
  }

  /// Asks for another time; the visit itself changes only once the hospital confirms.
  Future<void> move(Appointment appointment, TimeSlot slot, double? shownPrice) async {
    final request = MoveVisitRequest(
      startsAt: slot.startsAt,
      endsAt: slot.endsAt,
      shownPrice: shownPrice,
      expectedVersion: appointment.version,
    );
    await ref.read(bookingServiceProvider).move(appointment, request);
    await _requestsChanged();
  }

  Future<void> withdrawMove(Appointment appointment, MoveRequest move) async {
    await ref.read(bookingServiceProvider).withdrawMove(appointment, move);
    await _requestsChanged();
  }

  Future<void> _requestsChanged() async {
    ref.invalidate(bookingsProvider);
    ref.invalidate(homeSummaryProvider);
    await refresh();
  }
}

final appointmentsProvider = AsyncNotifierProvider<AppointmentsController, PagedItems<Appointment>>(
  AppointmentsController.new,
);
