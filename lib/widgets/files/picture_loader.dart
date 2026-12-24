import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/texts/file_texts.dart';
import '../../controllers/guardians/acting_controller.dart';
import '../../controllers/files/picture_controller.dart';
import '../../models/files/stored_file.dart';
import 'decoded_picture.dart';
import 'picture_failure.dart';

/// One picture from the server: loading, shown inside [frame], or why not with another try. Nothing once signed out.
class PictureLoader extends ConsumerWidget {
  const PictureLoader({
    super.key,
    required this.file,
    required this.decodeWidth,
    required this.decodeHeight,
    required this.frame,
  });

  final StoredFile file;
  final int decodeWidth;
  final int decodeHeight;
  final Widget Function(Widget picture) frame;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userId = ref.watch(carePatientIdProvider);
    if (userId == null) return const SizedBox.shrink();
    final provider = pictureProvider((userId: userId, path: file.path));
    void retry() => ref.invalidate(provider);
    return switch (ref.watch(provider)) {
      AsyncValue(isLoading: true) => frame(
        const Center(child: CircularProgressIndicator(semanticsLabel: FileTexts.loading)),
      ),
      AsyncValue(:final error?) => PictureFailure(error: error, onRetry: retry),
      AsyncValue(:final value?) => DecodedPicture(
        bytes: value,
        decodeWidth: decodeWidth,
        decodeHeight: decodeHeight,
        onRetry: retry,
        frame: frame,
      ),
      _ => const SizedBox.shrink(),
    };
  }
}
