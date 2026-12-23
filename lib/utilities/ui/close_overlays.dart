import 'package:flutter/widgets.dart';

/// Back, tried once for a form's last step and once more for the form itself.
const _triesForOne = 2;

/// Closes the forms, sheets and dialogs over the router's pages, as Back would, before another page opens under them.
/// False when one of them stays because it is sending something.
Future<bool> closeOverlays(NavigatorState root) async {
  for (final navigator in [root, ..._navigatorsIn(root)]) {
    if (navigator.mounted && !await _closeOver(navigator)) return false;
  }
  return true;
}

List<NavigatorState> _navigatorsIn(NavigatorState root) {
  final found = <NavigatorState>[];
  void visit(Element element) {
    if (element case StatefulElement(state: final NavigatorState navigator)) found.add(navigator);
    element.visitChildren(visit);
  }

  root.context.visitChildElements(visit);
  return found;
}

Future<bool> _closeOver(NavigatorState navigator) async {
  var top = _topOf(navigator);
  while (top.settings is! Page) {
    final closing = top;
    for (var tries = 0; tries < _triesForOne && closing.isCurrent; tries++) {
      await navigator.maybePop();
      // The form rebuilds before it answers Back again.
      await WidgetsBinding.instance.endOfFrame;
      if (!navigator.mounted) return true;
    }
    if (closing.isCurrent) return false;
    top = _topOf(navigator);
  }
  return true;
}

Route<dynamic> _topOf(NavigatorState navigator) {
  late Route<dynamic> top;
  navigator.popUntil((route) {
    top = route;
    return true;
  });
  return top;
}
