import 'error_message.dart';

/// Runs one change. When it fails for any reason but being offline, the data behind it may have moved on, so
/// [reload] brings the latest before the failure reaches the caller, who shows it and keeps what was typed.
Future<T> reloadingWhenRefused<T>(Future<T> Function() change, Future<void> Function() reload) async {
  try {
    return await change();
  } catch (error) {
    if (!isOffline(error)) await reload();
    rethrow;
  }
}
