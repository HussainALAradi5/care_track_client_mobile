import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../../models/files/stored_file.dart';
import '../common/display/near_screen.dart';
import 'picture_loader.dart';

/// A small picture that opens large, loaded only near the visible area. The whole picture shows, never a part of it: a scan cut at the edge could mislead.
class PictureThumbnail extends StatelessWidget {
  const PictureThumbnail({
    super.key,
    required this.file,
    required this.label,
    required this.size,
    required this.onOpen,
  });

  final StoredFile file;
  final String label;
  final Size size;
  final VoidCallback onOpen;

  Widget _box(BuildContext context, Widget picture) => Semantics(
    // Its own item for a screen reader, apart from the text of the message.
    container: true,
    button: true,
    image: true,
    label: label,
    child: Material(
      color: Theme.of(context).colorScheme.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(AppSpacing.small),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        child: SizedBox.fromSize(size: size, child: picture),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final pixels = size * MediaQuery.devicePixelRatioOf(context);
    return NearScreen(
      placeholder: _box(context, const SizedBox.shrink()),
      child: PictureLoader(
        file: file,
        decodeWidth: pixels.width.ceil(),
        decodeHeight: pixels.height.ceil(),
        frame: (picture) => _box(context, picture),
      ),
    );
  }
}
