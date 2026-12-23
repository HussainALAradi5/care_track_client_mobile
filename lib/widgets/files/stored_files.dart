import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../../constants/file_styles.dart';
import '../../constants/texts/file_texts.dart';
import '../../models/files/stored_file.dart';
import 'closed_file.dart';
import 'picture_thumbnail.dart';
import 'picture_viewer.dart';
import 'save_file_button.dart';

/// The files of one message or result, in their order: pictures to open, other files to save, and why the rest are
/// closed.
class StoredFiles extends StatelessWidget {
  const StoredFiles({super.key, required this.files, required this.pictureSize});

  final List<StoredFile> files;
  final Size pictureSize;

  @override
  Widget build(BuildContext context) {
    final pictures = [
      for (final f in files)
        if (f.isOpenPicture) f,
    ];
    return Wrap(
      spacing: AppSpacing.small,
      runSpacing: AppSpacing.small,
      children: [
        for (final file in files)
          if (FileStyles.closed[file.status] case final style?)
            ClosedFile(style: style)
          else if (pictures.indexOf(file) case final index when index >= 0)
            PictureThumbnail(
              key: ValueKey(file.path),
              file: file,
              label: FileTexts.picture(index + 1, pictures.length),
              size: pictureSize,
              onOpen: () => openPictures(context, pictures, index),
            )
          else
            SaveFileButton(key: ValueKey(file.path), file: file),
      ],
    );
  }
}
