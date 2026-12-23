import 'package:flutter/material.dart';

import '../../../constants/app_constants.dart';

/// Builds [child] only while it is on screen or close to it, and [placeholder] otherwise, so a long page doesn't hold
/// everything on it in memory. Outside a scrolling page the child shows right away.
class NearScreen extends StatefulWidget {
  const NearScreen({super.key, required this.placeholder, required this.child});

  /// As large as the child, so nothing moves when they change places.
  final Widget placeholder;
  final Widget child;

  @override
  State<NearScreen> createState() => _NearScreenState();
}

class _NearScreenState extends State<NearScreen> {
  ScrollableState? _scrollable;
  var _near = false;
  var _watching = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _scrollable = Scrollable.maybeOf(context);
    if (_scrollable == null) {
      _near = true;
    } else if (!_watching) {
      _watching = true;
      _checkAfterFrame();
    }
  }

  /// After every frame, not only on scrolling: a section above that grows or closes moves this one too. It asks for no
  /// frame of its own.
  void _checkAfterFrame() => WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!mounted) return;
    final near = _isNear();
    if (near != _near) setState(() => _near = near);
    _checkAfterFrame();
  });

  bool _isNear() {
    final box = context.findRenderObject();
    final page = _scrollable?.context.findRenderObject();
    if (page == null) return true;
    if (box is! RenderBox || page is! RenderBox || !box.attached || !box.hasSize || !page.hasSize) return _near;
    // It leaves later than it comes, so a small scroll back and forth does not load it again and again.
    final margin = _near ? AppConstants.keepNearScreen : AppConstants.loadNearScreen;
    final place = box.localToGlobal(Offset.zero, ancestor: page) & box.size;
    return (Offset.zero & page.size).inflate(margin).overlaps(place);
  }

  @override
  Widget build(BuildContext context) => _near ? widget.child : widget.placeholder;
}
