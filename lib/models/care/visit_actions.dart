/// Which changes of a visit are offered to the person looking at it. The server checks each one again.
class VisitActions {
  const VisitActions({
    required this.start,
    required this.recordTreatment,
    required this.handOver,
    required this.finish,
  });

  /// Entering the room and starting the visit.
  final bool start;
  final bool recordTreatment;
  final bool handOver;
  final bool finish;
}
