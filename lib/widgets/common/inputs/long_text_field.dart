import 'package:flutter/material.dart';

/// A text field that grows with what is written, up to the server's limit.
class LongTextField extends StatelessWidget {
  const LongTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.maxLength,
    required this.onChanged,
    this.minLines = 2,
    this.maxLines = 6,
    this.helper,
  });

  final TextEditingController controller;
  final String label;
  final int maxLength;
  final ValueChanged<String> onChanged;
  final int minLines;
  final int maxLines;
  final String? helper;

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    minLines: minLines,
    maxLines: maxLines,
    maxLength: maxLength,
    textCapitalization: TextCapitalization.sentences,
    decoration: InputDecoration(labelText: label, helperText: helper, helperMaxLines: 3, alignLabelWithHint: true),
    onChanged: onChanged,
  );
}
