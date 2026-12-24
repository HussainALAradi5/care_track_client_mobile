import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/workforce/my_room_coverage.dart';
import '../../utilities/http/refused_change.dart';
import '../care/visit_hospital_provider.dart';
import '../core/service_providers.dart';
import '../ui/language_controller.dart';

/// The clinician's own rooms today, by start time, with checking in to and out of them.
class MyRoomsController extends AsyncNotifier<List<MyRoomCoverage>> {
  @override
  Future<List<MyRoomCoverage>> build() async {
    // Names come in the language of the app.
    ref.watch(languageProvider);
    final hospitalId = ref.watch(visitHospitalIdProvider);
    return hospitalId == null ? const [] : ref.read(roomCoverageServiceProvider).mineToday(hospitalId);
  }

  Future<void> checkIn(MyRoomCoverage room) =>
      _change((hospitalId) => ref.read(roomCoverageServiceProvider).checkIn(hospitalId, room.id));

  Future<void> checkOut(MyRoomCoverage room) =>
      _change((hospitalId) => ref.read(roomCoverageServiceProvider).checkOut(hospitalId, room.id));

  /// The answer carries no room name, so the rooms are read again; the button stays locked until then.
  Future<void> _change(Future<void> Function(String hospitalId) call) async {
    final hospitalId = ref.read(visitHospitalIdProvider);
    if (hospitalId == null) return;
    await reloadingWhenRefused(() => call(hospitalId), reload);
    await reload();
  }

  /// Loads the rooms again; a failed load keeps what is shown.
  Future<void> reload() async {
    if (!ref.mounted) return;
    ref.invalidateSelf();
    await future.then<void>((_) {}, onError: (_) {});
  }
}

final myRoomsProvider = AsyncNotifierProvider.autoDispose<MyRoomsController, List<MyRoomCoverage>>(
  MyRoomsController.new,
);
