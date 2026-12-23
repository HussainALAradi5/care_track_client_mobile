import '../../enums/workforce/room_coverage_status.dart';

/// Server MyRoomCoverageDto: a room the caller is planned in today.
class MyRoomCoverage {
  const MyRoomCoverage({
    required this.id,
    required this.roomId,
    required this.roomName,
    required this.startsAt,
    required this.endsAt,
    required this.status,
    required this.clockedIn,
  });

  final String id;
  final String roomId;
  final String roomName;
  final DateTime startsAt;
  final DateTime endsAt;
  final RoomCoverageStatus status;

  /// Clocked in to the shift this room belongs to; the room refuses check-in without it.
  final bool clockedIn;

  bool get isCheckedIn => status == RoomCoverageStatus.checkedIn;

  factory MyRoomCoverage.fromJson(Map<String, dynamic> json) => MyRoomCoverage(
    id: json['id'] as String,
    roomId: json['roomId'] as String,
    roomName: json['roomName'] as String,
    startsAt: DateTime.parse(json['startsAt'] as String).toLocal(),
    endsAt: DateTime.parse(json['endsAt'] as String).toLocal(),
    status: RoomCoverageStatus.fromWire(json['status'] as String),
    clockedIn: json['clockedIn'] as bool,
  );
}
