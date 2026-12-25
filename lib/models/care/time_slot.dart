/// One choosable consultation interval in the slot picker.
class TimeSlot {
  const TimeSlot({required this.startsAt, required this.endsAt, required this.clock, required this.past});

  final DateTime startsAt;
  final DateTime endsAt;

  /// The start on the hospital's own clock.
  final DateTime clock;
  final bool past;
}
