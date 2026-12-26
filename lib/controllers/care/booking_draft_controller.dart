import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../guardians/acting_controller.dart';
import '../../constants/error_codes.dart';
import '../../constants/texts/common_texts.dart';
import '../../dtos/care/create_booking_request.dart';
import '../../enums/care/slot_filter.dart';
import '../../models/care/bookable_doctor.dart';
import '../../models/care/booking_draft.dart';
import '../../models/care/time_slot.dart';
import '../../models/common/user_facing_error.dart';
import '../../utilities/care/booking_refusal.dart';
import '../../utilities/http/error_message.dart';
import '../../validations/care/booking_interval.dart';
import '../core/service_providers.dart';
import 'booking_options_controller.dart';
import 'bookings_controller.dart';
import 'free_times_controller.dart';
import 'patient_context_controller.dart';

const _hospitalStep = 0;
const _timeStep = 2;
const _lastStep = 3;

/// The booking wizard: hospital with its price → one of its doctors → a free time → review and send.
class BookingDraftController extends Notifier<BookingDraft> {
  @override
  BookingDraft build() {
    ref.watch(carePatientIdProvider);
    return const BookingDraft();
  }

  bool get canContinue {
    final draft = state;
    return switch (draft.step) {
      // A private hospital without a price can't be booked.
      _hospitalStep => ref.read(bookingOptionsProvider).value?.price != null,
      1 => draft.doctor != null,
      _timeStep => draft.slot != null,
      _ => true,
    };
  }

  void next() {
    if (canContinue) state = state.copyWith(step: (state.step + 1).clamp(0, _lastStep));
  }

  void back() => state = state.copyWith(step: (state.step - 1).clamp(0, _lastStep));

  Future<void> chooseHospital(String hospitalId) async {
    if (ref.read(selectedHospitalProvider)?.id == hospitalId) return;
    // The doctor, the day and the price were the other hospital's.
    state = const BookingDraft();
    await ref.read(patientContextProvider.notifier).select(hospitalId);
  }

  /// Another doctor has other times.
  void chooseDoctor(BookableDoctor doctor) {
    if (doctor.id == state.doctor?.id) return;
    state = state.copyWith(doctor: doctor, day: () => null, slot: () => null);
  }

  void chooseDay(String day) => state = state.copyWith(day: () => day, slot: () => null);
  void chooseDuration(int minutes) => state = state.copyWith(durationMinutes: minutes, slot: () => null);
  void chooseFilter(SlotFilter filter) => state = state.copyWith(filter: filter);
  void chooseSlot(TimeSlot slot) => state = state.copyWith(slot: () => slot);

  /// The earliest free time, on its day.
  void chooseNext(String day, TimeSlot slot) =>
      state = state.copyWith(filter: SlotFilter.free, day: () => day, slot: () => slot);

  /// Sends the request; throws a readable message when the chosen time is no longer valid.
  Future<void> submit() async {
    final hospital = ref.read(selectedHospitalProvider);
    final options = ref.read(bookingOptionsProvider).value;
    final draft = state;
    final (doctor, slot) = (draft.doctor, draft.slot);
    if (hospital == null || options == null || doctor == null || slot == null) {
      throw UserFacingError(CommonTexts.genericError);
    }
    if (!isValidBookingInterval(slot.startsAt, slot.endsAt, DateTime.now())) {
      state = draft.copyWith(step: _timeStep, slot: () => null);
      throw UserFacingError(CommonTexts.errorCodes['BOOKING_INTERVAL_INVALID']!);
    }
    final request = CreateBookingRequest(
      clinicianId: doctor.id,
      startsAt: slot.startsAt,
      endsAt: slot.endsAt,
      shownPrice: options.price,
    );
    try {
      await ref.read(bookingServiceProvider).create(hospital.id, request);
    } catch (error) {
      await _showWhatChanged(apiErrorCodeOf(error));
      throw bookingRefusal(error);
    }
    ref.invalidate(bookingsProvider);
  }

  /// Empties the wizard. Called once the sent request is announced; emptying it earlier removes the button that does it.
  void restart() => state = const BookingDraft();

  /// What changed at the hospital meanwhile is loaded again, and the person looks at it before sending.
  Future<void> _showWhatChanged(String? code) async {
    if (ErrorCodes.timeRefused.contains(code)) {
      ref.invalidate(freeTimesProvider);
      state = state.copyWith(step: _timeStep, slot: () => null);
      return;
    }
    if (code != ErrorCodes.priceChanged && code != ErrorCodes.priceNotConfigured) return;
    ref.invalidate(bookingOptionsProvider);
    try {
      await ref.read(bookingOptionsProvider.future);
    } catch (_) {
      // The screen shows that it could not be loaded, with a way to try again.
    }
    state = code == ErrorCodes.priceChanged ? state.copyWith(priceChanged: true) : state.copyWith(step: _hospitalStep);
  }
}

final bookingDraftProvider = NotifierProvider.autoDispose<BookingDraftController, BookingDraft>(
  BookingDraftController.new,
);
