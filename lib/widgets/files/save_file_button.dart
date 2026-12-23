import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/texts/file_texts.dart';
import '../../controllers/files/file_saver.dart';
import '../../models/files/stored_file.dart';
import '../common/feedback/app_snack.dart';

/// Saves one file on the phone; a refusal shows as a snack. [compact] shows only the icon.
class SaveFileButton extends ConsumerStatefulWidget {
  const SaveFileButton({super.key, required this.file, this.compact = false});

  final StoredFile file;
  final bool compact;

  @override
  ConsumerState<SaveFileButton> createState() => _SaveFileButtonState();
}

class _SaveFileButtonState extends ConsumerState<SaveFileButton> {
  var _busy = false;

  Future<void> _save() async {
    setState(() => _busy = true);
    try {
      final saved = await ref.read(fileSaverProvider).save(widget.file);
      if (saved && mounted) AppSnack.success(context, FileTexts.saved);
    } catch (error) {
      if (mounted) AppSnack.error(context, error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    const icon = Icon(Icons.download_rounded);
    final onPressed = _busy ? null : _save;
    return widget.compact
        ? IconButton(tooltip: FileTexts.save, onPressed: onPressed, icon: icon)
        : TextButton.icon(onPressed: onPressed, icon: icon, label: const Text(FileTexts.savePdf));
  }
}
