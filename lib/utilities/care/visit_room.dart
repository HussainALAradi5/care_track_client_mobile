import '../../enums/workforce/room_coverage_status.dart';
import '../../models/workforce/my_room_coverage.dart';

/// The room the clinician is in now. A room whose planned time has ended no longer counts: the server refuses to
/// start a visit there.
MyRoomCoverage? currentRoom(List<MyRoomCoverage> rooms, DateTime now) =>
    rooms.where((r) => r.isCheckedIn && r.endsAt.isAfter(now)).firstOrNull;

/// The room to check in to: the first planned one whose time has not ended ([rooms] come in start order).
MyRoomCoverage? nextRoom(List<MyRoomCoverage> rooms, DateTime now) =>
    rooms.where((r) => r.status == RoomCoverageStatus.planned && r.endsAt.isAfter(now)).firstOrNull;
