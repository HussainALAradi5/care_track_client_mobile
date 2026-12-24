import '../l10n/texts.dart';

import 'package:flutter/material.dart';

import '../enums/files/media_status.dart';
import '../enums/ui/status_tone.dart';
import '../models/ui/status_style.dart';

/// How pictures show and load, and what a file says instead when it cannot be opened.
class FileStyles {
  const FileStyles._();

  static const chatPicture = Size(240, 180);
  static const resultPicture = Size(120, 120);

  /// The longest side a large picture is decoded to: sharp when zoomed, and never more than about 36 MB of memory.
  static const viewerPixels = 3072;
  static const maxZoom = 6.0;
  static const loadsAtOnce = 3;

  static Map<MediaStatus, StatusStyle> get closed => {
    MediaStatus.quarantined: StatusStyle(
      label: texts.fileStylesClosedQuarantined,
      tone: StatusTone.warning,
      icon: Icons.hourglass_top_rounded,
    ),
    MediaStatus.rejected: StatusStyle(
      label: texts.fileStylesClosedRejected,
      tone: StatusTone.danger,
      icon: Icons.block_rounded,
    ),
    MediaStatus.revoked: StatusStyle(
      label: texts.fileStylesClosedRevoked,
      tone: StatusTone.neutral,
      icon: Icons.link_off_rounded,
    ),
  };
}
