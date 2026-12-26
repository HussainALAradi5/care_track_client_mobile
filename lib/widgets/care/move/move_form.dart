import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/error_codes.dart';
import '../../../constants/route_paths.dart';
import '../../../constants/scheduling.dart';
import '../../../constants/texts/booking_texts.dart';
import '../../../constants/texts/common_texts.dart';
import '../../../constants/texts/move_texts.dart';
import '../../../controllers/care/appointments_controller.dart';
import '../../../controllers/care/free_times_controller.dart';
import '../../../controllers/care/my_appointment_controller.dart';
import '../../../controllers/ui/clock_controller.dart';
import '../../../enums/care/slot_filter.dart';
import '../../../models/care/appointment.dart';
import '../../../models/care/booking_options.dart';
import '../../../models/care/free_times.dart';
import '../../../models/care/time_slot.dart';
import '../../../utilities/billing/price_label.dart';
import '../../../utilities/care/booking_refusal.dart';
import '../../../utilities/http/error_message.dart';
import '../../../utilities/time/dates.dart';
import '../../common/buttons/app_button.dart';
import '../../common/feedback/app_snack.dart';
import '../../common/feedback/async_body.dart';
import '../book/booking_note.dart';
import '../book/review_row.dart';
import '../slots/slot_picker.dart';

/// What the server says when the visit itself is no longer as the screen shows it.
const _visitChanged = {
  ErrorCodes.versionConflict,
  ErrorCodes.appointmentStateInvalid,
  ErrorCodes.cancellationWindowClosed,
  ErrorCodes.moveAlreadyRequested,
};

/// The free times for a visit that can be moved, the new time with its price, and the button that asks for it.
class MoveForm extends ConsumerStatefulWidget {
  const MoveForm({super.key, required this.visit});

  final Appointment visit;

  @override
  ConsumerState<MoveForm> createState() => _MoveFormState();
}

class _MoveFormState extends ConsumerState<MoveForm> {
  String? _day;
  TimeSlot? _slot;
  SlotFilter _filter = SlotFilter.free;
  bool _priceChanged = false;
  FreeTimesOf get _times => (doctorId: widget.visit.clinicianId, movedId: widget.visit.id);
  late int _minutes = _lengthOf(widget.visit);

  /// The visit keeps its length until the person chooses another.
  static int _lengthOf(Appointment visit) {
    final own = visit.endsAt.difference(visit.startsAt).inMinutes;
    return Scheduling.durationOptions.contains(own) ? own : Scheduling.defaultDurationMinutes;
  }

  /// Another day or length has other times.
  void _choose({String? day, int? minutes}) => setState(() {
    _day = day ?? _day;
    _minutes = minutes ?? _minutes;
    _slot = null;
  });

  Future<void> _send(BookingOptions options, TimeSlot slot) async {
    try {
      await ref.read(appointmentsProvider.notifier).move(widget.visit, slot, options.price);
    } catch (error) {
      _showWhatChanged(apiErrorCodeOf(error));
      throw bookingRefusal(error);
    }
  }

  /// What changed meanwhile is loaded again, and the person looks at it before sending.
  void _showWhatChanged(String? code) {
    if (!mounted) return;
    if (_visitChanged.contains(code)) {
      ref.invalidate(myAppointmentProvider(widget.visit.id));
      return;
    }
    // After a lost connection the choice stays, to send it again.
    if (code == null) return;
    ref.invalidate(freeTimesProvider(_times));
    setState(() {
      _priceChanged = _priceChanged || code == ErrorCodes.priceChanged;
      if (code != ErrorCodes.priceChanged) _slot = null;
    });
  }

  @override
  Widget build(BuildContext context) => AsyncBody(
    value: ref.watch(freeTimesProvider(_times)),
    skeletonRows: 3,
    onRetry: () => ref.invalidate(freeTimesProvider(_times)),
    data: (times) => times == null ? const SizedBox.shrink() : _form(context, times),
  );

  Widget _form(BuildContext context, FreeTimes times) {
    final options = times.options;
    final visit = widget.visit;
    final (slot, price) = (_slot, options.price);
    final oldTime = visitTime(visit.startsAt, null, utcOffsetMinutes: visit.utcOffsetMinutes, timeZone: visit.timeZone);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SlotPicker(
          times: times,
          currentStart: visit.startsAt,
          filter: _filter,
          day: _day,
          durationMinutes: _minutes,
          selected: slot,
          now: ref.watch(nowProvider),
          onDay: (day) => _choose(day: day),
          onDuration: (minutes) => _choose(minutes: minutes),
          onFilter: (filter) => setState(() => _filter = filter),
          onSlot: (chosen) => setState(() => _slot = chosen),
          onNext: (day, chosen) => setState(() {
            _day = day;
            _slot = chosen;
            _filter = SlotFilter.free;
          }),
        ),
        const SizedBox(height: AppSpacing.medium),
        ReviewRow(
          icon: Icons.schedule_rounded,
          label: MoveTexts.newTime,
          value: slot == null ? MoveTexts.chooseTime : slotTime(slot, options.timeZone),
        ),
        if (price != null) ReviewRow(icon: Icons.sell_rounded, label: BookingTexts.price, value: priceToPay(price)),
        if (_priceChanged)
          BookingNote(icon: Icons.price_change_rounded, text: CommonTexts.errorCodes['PRICE_CHANGED']!, strong: true),
        BookingNote(icon: Icons.info_outline_rounded, text: MoveTexts.stays(oldTime)),
        const SizedBox(height: AppSpacing.medium),
        AppButton(
          label: MoveTexts.send,
          icon: Icons.send_rounded,
          expand: true,
          onPressed: slot == null ? null : () => _send(options, slot),
          onDone: () {
            AppSnack.success(context, MoveTexts.sent);
            context.go(RoutePaths.visits);
          },
          // A refusal may load the visit again, which removes this button.
          onError: (error) {
            if (context.mounted) AppSnack.error(context, error);
          },
        ),
      ],
    );
  }
}
