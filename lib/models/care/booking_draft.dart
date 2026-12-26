import '../../constants/scheduling.dart';
import '../../enums/care/slot_filter.dart';
import 'bookable_doctor.dart';
import 'time_slot.dart';

/// What the person has chosen so far in the booking wizard.
class BookingDraft {
  const BookingDraft({
    this.step = 0,
    this.doctor,
    this.day,
    this.durationMinutes = Scheduling.defaultDurationMinutes,
    this.filter = SlotFilter.free,
    this.slot,
    this.priceChanged = false,
  });

  final int step;
  final BookableDoctor? doctor;

  /// '2026-12-16' on the hospital's calendar; null until the person picks one.
  final String? day;
  final int durationMinutes;
  final SlotFilter filter;
  final TimeSlot? slot;

  /// The review shows a price that is not the one from before.
  final bool priceChanged;

  BookingDraft copyWith({
    int? step,
    BookableDoctor? doctor,
    String? Function()? day,
    int? durationMinutes,
    SlotFilter? filter,
    TimeSlot? Function()? slot,
    bool? priceChanged,
  }) => BookingDraft(
    step: step ?? this.step,
    doctor: doctor ?? this.doctor,
    day: day == null ? this.day : day(),
    durationMinutes: durationMinutes ?? this.durationMinutes,
    filter: filter ?? this.filter,
    slot: slot == null ? this.slot : slot(),
    priceChanged: priceChanged ?? this.priceChanged,
  );
}
