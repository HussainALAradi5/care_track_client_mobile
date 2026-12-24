import 'package:flutter/material.dart';

import '../../../utilities/text/digits.dart';

/// A number typed into a form: its rule shows under it, in the error colour while what is typed breaks it.
class NumberField extends StatelessWidget {
  const NumberField({
    super.key,
    required this.controller,
    required this.label,
    required this.rule,
    required this.isValid,
    required this.onChanged,
    this.decimal = false,
  });

  final TextEditingController controller;
  final String label;
  final String rule;
  final bool isValid;
  final ValueChanged<String> onChanged;
  final bool decimal;

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    keyboardType: TextInputType.numberWithOptions(decimal: decimal),
    inputFormatters: const [LatinDigitsFormatter()],
    decoration: InputDecoration(
      labelText: label,
      helperText: rule,
      helperMaxLines: 2,
      errorText: isValid || controller.text.isEmpty ? null : rule,
      errorMaxLines: 2,
    ),
    onChanged: onChanged,
  );
}
