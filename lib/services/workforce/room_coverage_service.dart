import '../../config/endpoints.dart';
import '../../models/workforce/my_room_coverage.dart';
import '../api/api_client.dart';

/// The clinician's own rooms today, and checking in to and out of them.
class RoomCoverageService {
  RoomCoverageService(this._api);

  final ApiClient _api;

  Future<List<MyRoomCoverage>> mineToday(String hospitalId) async => [
    for (final item in await _api.getList(Endpoints.myRoomsToday(hospitalId)))
      MyRoomCoverage.fromJson(item as Map<String, dynamic>),
  ];

  Future<void> checkIn(String hospitalId, String coverageId) =>
      _api.post(Endpoints.roomCheckIn(hospitalId, coverageId));

  Future<void> checkOut(String hospitalId, String coverageId) =>
      _api.post(Endpoints.roomCheckOut(hospitalId, coverageId));
}
