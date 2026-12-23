import 'package:flutter/material.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/texts/common_texts.dart';
import '../../../utilities/http/error_message.dart';
import '../buttons/app_button.dart';

/// Opens a [FormSheet]; true once it was sent. Only Close or Back leaves it, so a slip of the finger never loses
/// what was typed.
Future<bool> showFormSheet(BuildContext context, Widget form) async =>
    await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      isDismissible: false,
      enableDrag: false,
      showDragHandle: false,
      builder: (_) => form,
    ) ??
    false;

/// A form in a sheet with one action. While it is sent the sheet stays open; a refusal shows above the button and
/// everything typed stays.
class FormSheet extends StatefulWidget {
  const FormSheet({
    super.key,
    required this.title,
    required this.submitLabel,
    required this.onSubmit,
    required this.children,
    this.hint,
    this.submitIcon,
  });

  final String title;
  final String? hint;
  final String submitLabel;
  final IconData? submitIcon;

  /// Null while the form is not complete.
  final Future<void> Function()? onSubmit;
  final List<Widget> children;

  @override
  State<FormSheet> createState() => _FormSheetState();
}

class _FormSheetState extends State<FormSheet> {
  var _busy = false;
  Object? _error;

  Future<void> _submit() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.onSubmit!();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _close(bool sent) {
    if (ModalRoute.of(context)?.isCurrent ?? false) Navigator.pop(context, sent);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return PopScope(
      canPop: !_busy,
      child: SingleChildScrollView(
        padding: AppSpacing.sheet.add(EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(child: Text(widget.title, style: theme.textTheme.titleLarge)),
                IconButton(
                  tooltip: CommonTexts.close,
                  onPressed: _busy ? null : () => _close(false),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
            if (widget.hint != null)
              Text(widget.hint!, style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
            const SizedBox(height: AppSpacing.large),
            for (final child in widget.children) ...[child, const SizedBox(height: AppSpacing.medium)],
            if (_error != null) ...[
              Semantics(
                liveRegion: true,
                child: Text(errorMessageOf(_error), style: theme.textTheme.bodyMedium?.copyWith(color: scheme.error)),
              ),
              const SizedBox(height: AppSpacing.medium),
            ],
            AppButton(
              label: widget.submitLabel,
              icon: widget.submitIcon,
              expand: true,
              onPressed: widget.onSubmit == null ? null : _submit,
              onDone: () => _close(true),
              onError: (error) {
                if (mounted) setState(() => _error = error);
              },
            ),
          ],
        ),
      ),
    );
  }
}
