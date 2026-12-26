import '../../enums/care/own_time_kind.dart';
import 'open_time.dart';

/// Server OwnTimeDto: when the patient already has a visit, or waits for an answer.
class OwnTime extends OpenTime {
  const OwnTime({required super.startsAt, required super.endsAt, required this.kind});

  final OwnTimeKind kind;

  factory OwnTime.fromJson(Map<String, dynamic> json) => OwnTime(
    startsAt: DateTime.parse(json['startsAt'] as String),
    endsAt: DateTime.parse(json['endsAt'] as String),
    kind: OwnTimeKind.fromWire(json['kind'] as String),
  );
}
