import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/error_codes.dart';
import '../../constants/privacy_rules.dart';
import '../../utilities/http/error_message.dart';
import '../guardians/acting_controller.dart';
import '../core/service_providers.dart';

/// Saves the person's copy of their data where they choose; the app keeps none of it.
class DataCopySaver {
  DataCopySaver(this._ref);

  final Ref _ref;

  /// False when the person stopped at the sign-in or the save dialog, or signed out meanwhile.
  Future<bool> save(String hospitalId) async {
    final userId = _ref.read(carePatientIdProvider);
    final bytes = await _afterFreshSignIn(() => _ref.read(privacyServiceProvider).copy(hospitalId));
    if (bytes == null || _ref.read(carePatientIdProvider) != userId) return false;
    return _ref.read(fileAccessProvider).save(PrivacyRules.copyFileName, bytes);
  }

  /// Signs in again once when the server wants a fresh sign-in; null when the person closed it.
  Future<Uint8List?> _afterFreshSignIn(Future<Uint8List> Function() read) async {
    try {
      return await read();
    } catch (error) {
      if (apiErrorCodeOf(error) != ErrorCodes.signInAgain) rethrow;
      return await _ref.read(authServiceProvider).signInAgain() ? await read() : null;
    }
  }
}

final dataCopySaverProvider = Provider(DataCopySaver.new);
