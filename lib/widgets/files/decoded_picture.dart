import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../../constants/texts/file_texts.dart';
import '../../models/common/user_facing_error.dart';
import 'picture_failure.dart';

/// Draws [bytes], decoded to fit [decodeWidth] by [decodeHeight] pixels and never larger. Flutter's image cache would
/// keep the picture after it left the screen, so it is taken out there. Bytes that are no picture say so.
class DecodedPicture extends StatefulWidget {
  const DecodedPicture({
    super.key,
    required this.bytes,
    required this.decodeWidth,
    required this.decodeHeight,
    required this.onRetry,
    required this.frame,
  });

  final Uint8List bytes;
  final int decodeWidth;
  final int decodeHeight;
  final VoidCallback onRetry;

  /// What goes around the picture; not used when it could not be read.
  final Widget Function(Widget picture) frame;

  @override
  State<DecodedPicture> createState() => _DecodedPictureState();
}

class _DecodedPictureState extends State<DecodedPicture> {
  late ImageProvider _image = _decoded();

  ImageProvider _decoded() => ResizeImage(
    MemoryImage(widget.bytes),
    width: widget.decodeWidth,
    height: widget.decodeHeight,
    policy: ResizeImagePolicy.fit,
  );

  @override
  void didUpdateWidget(DecodedPicture old) {
    super.didUpdateWidget(old);
    if (identical(old.bytes, widget.bytes) &&
        old.decodeWidth == widget.decodeWidth &&
        old.decodeHeight == widget.decodeHeight) {
      return;
    }
    unawaited(_image.evict());
    _image = _decoded();
  }

  @override
  void dispose() {
    unawaited(_image.evict());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Image(
    image: _image,
    fit: BoxFit.contain,
    excludeFromSemantics: true,
    frameBuilder: (_, picture, _, _) => widget.frame(picture),
    errorBuilder: (_, _, _) => PictureFailure(error: const UserFacingError(FileTexts.broken), onRetry: widget.onRetry),
  );
}
