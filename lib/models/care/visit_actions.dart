/// Which changes of a visit are offered to the person looking at it. The server checks each one again.
class VisitActions {
  const VisitActions({
    required this.start,
    required this.recordTreatment,
    required this.handOver,
    required this.finish,
    required this.prescribe,
    required this.orderTests,
  });

  /// Entering the room and starting the visit.
  final bool start;
  final bool recordTreatment;
  final bool handOver;
  final bool finish;

  /// Prescribing starts where the visit ends.
  final bool prescribe;

  /// Tests are ordered during the visit or after it.
  final bool orderTests;
}
