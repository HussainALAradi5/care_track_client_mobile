import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../constants/file_styles.dart';
import '../../models/files/stored_file.dart';
import 'picture_loader.dart';

/// One large picture that two fingers zoom. [onZoomed] says when it no longer fits, and when it does again.
class PicturePage extends StatefulWidget {
  const PicturePage({super.key, required this.file, required this.label, required this.onZoomed});

  final StoredFile file;
  final String label;
  final ValueChanged<bool> onZoomed;

  @override
  State<PicturePage> createState() => _PicturePageState();
}

class _PicturePageState extends State<PicturePage> {
  /// No distance is far enough for one finger to start moving the picture; two still zoom.
  static const _twoFingersOnly = DeviceGestureSettings(touchSlop: double.infinity);

  final _zoom = TransformationController();
  var _zoomed = false;

  @override
  void dispose() {
    _zoom.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Center(
    child: PictureLoader(
      file: widget.file,
      decodeWidth: FileStyles.viewerPixels,
      decodeHeight: FileStyles.viewerPixels,
      frame: (picture) => MediaQuery(
        // While the picture fits, one finger is left to the page swipe; otherwise a quick swipe is lost to the zoom.
        data: MediaQuery.of(context).copyWith(gestureSettings: _zoomed ? null : _twoFingersOnly),
        child: InteractiveViewer(
          transformationController: _zoom,
          maxScale: FileStyles.maxZoom,
          onInteractionEnd: (_) {
            setState(() => _zoomed = _zoom.value.getMaxScaleOnAxis() > 1);
            widget.onZoomed(_zoomed);
          },
          child: Semantics(
            image: true,
            label: widget.label,
            child: SizedBox.expand(child: picture),
          ),
        ),
      ),
    ),
  );
}
