import '../../enums/care/slot_state.dart';

/// One start time in the slot picker.
class TimeSlot {
  const TimeSlot({required this.startsAt, required this.endsAt, required this.clock, required this.state});

  final DateTime startsAt;
  final DateTime endsAt;

  /// The start on the hospital's own clock.
  final DateTime clock;
  final SlotState state;

  bool get isFree => state == SlotState.free;
}
