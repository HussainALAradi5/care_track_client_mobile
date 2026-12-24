import 'package:flutter/material.dart';

import '../../enums/ui/app_language.dart';

/// Draws every open screen again when the language changes, also the parts that never change otherwise. The person stays
/// where they are and keeps what they typed.
class RedrawOnLanguage extends StatefulWidget {
  const RedrawOnLanguage({super.key, required this.language, required this.child});

  final AppLanguage language;
  final Widget child;

  @override
  State<RedrawOnLanguage> createState() => _RedrawOnLanguageState();
}

class _RedrawOnLanguageState extends State<RedrawOnLanguage> {
  @override
  void didUpdateWidget(RedrawOnLanguage old) {
    super.didUpdateWidget(old);
    if (old.language != widget.language) (context as Element).visitChildren(_redraw);
  }

  void _redraw(Element element) {
    element.markNeedsBuild();
    element.visitChildren(_redraw);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
