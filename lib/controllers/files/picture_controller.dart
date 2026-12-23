import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/file_styles.dart';
import '../../utilities/files/load_queue.dart';
import '../core/service_providers.dart';

/// Whose copy of which file, so one person's picture never shows to the next one signed in.
typedef PictureKey = ({String userId, String path});

final _queueProvider = Provider((_) => LoadQueue(FileStyles.loadsAtOnce));

/// The bytes of one picture, a few loading at a time. They live in memory only, and go as soon as nothing on screen
/// shows the picture; a load nobody waits for any more is stopped.
final pictureProvider = FutureProvider.autoDispose.family<Uint8List, PictureKey>((ref, key) {
  final service = ref.read(storedFileServiceProvider);
  final stop = CancelToken();
  ref.onDispose(stop.cancel);
  return ref.read(_queueProvider).run(() => service.open(key.path, stop: stop));
});
