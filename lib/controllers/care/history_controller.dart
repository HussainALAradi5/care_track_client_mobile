import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/permission_codes.dart';
import '../../utilities/http/refused_change.dart';
import 'staff_paged_controller.dart';

/// One patient's history of one kind, newest first.
abstract class HistoryController<T> extends StaffPagedController<T> {
  HistoryController(this.patientId);

  final String patientId;

  @override
  String get permission => PermissionCodes.clinicalHistoryWrite;

  String idOf(T entry);

  /// Records an entry and shows it first, unless a reload already shows it. The last row makes room for it while more pages wait, so the next page
  /// neither repeats nor skips one.
  Future<void> record(Future<T> Function(String hospitalId) call) async {
    final hospitalId = readHospitalId();
    if (hospitalId == null) return;
    final added = await reloadingWhenRefused(() => call(hospitalId), _reload);
    if (!ref.mounted || readHospitalId() != hospitalId) return;
    final current = state.value;
    if (current == null) return ref.invalidateSelf();
    if (current.items.any((entry) => idOf(entry) == idOf(added))) return;
    final kept = current.hasNext ? current.items.take(current.items.length - 1) : current.items;
    state = AsyncData(current.copyWith(items: [added, ...kept]));
  }

  Future<void> _reload() async {
    if (!ref.mounted) return;
    ref.invalidateSelf();
    await future.then<void>((_) {}, onError: (_) {});
  }
}
