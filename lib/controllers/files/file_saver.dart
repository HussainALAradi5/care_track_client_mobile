import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/files/stored_file.dart';
import '../guardians/acting_controller.dart';
import '../core/service_providers.dart';

/// Puts a file on the phone, only because the person asked for it.
class FileSaver {
  FileSaver(this._ref);

  final Ref _ref;

  /// False when the save dialog was dismissed, or the person signed out while the file was on its way.
  Future<bool> save(StoredFile file) async {
    final userId = _ref.read(carePatientIdProvider);
    final bytes = await _ref.read(storedFileServiceProvider).open(file.path);
    if (_ref.read(carePatientIdProvider) != userId) return false;
    return _ref.read(fileAccessProvider).save(file.name, bytes);
  }
}

final fileSaverProvider = Provider(FileSaver.new);
