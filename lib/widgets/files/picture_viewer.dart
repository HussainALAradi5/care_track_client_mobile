import 'package:flutter/material.dart';

import '../../config/theme/app_theme.dart';
import '../../constants/texts/common_texts.dart';
import '../../constants/texts/file_texts.dart';
import '../../models/files/stored_file.dart';
import 'picture_page.dart';
import 'save_file_button.dart';

/// Opens [pictures] over the whole screen, starting with the one at [index].
Future<void> openPictures(BuildContext context, List<StoredFile> pictures, int index) =>
    Navigator.of(context, rootNavigator: true).push<void>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => PictureViewer(pictures: pictures, first: index),
      ),
    );

/// Pictures one at a time: two fingers zoom, a swipe shows the next. Dark, so a scan is easy to read.
class PictureViewer extends StatefulWidget {
  const PictureViewer({super.key, required this.pictures, this.first = 0});

  final List<StoredFile> pictures;
  final int first;

  @override
  State<PictureViewer> createState() => _PictureViewerState();
}

class _PictureViewerState extends State<PictureViewer> {
  late final _pages = PageController(initialPage: widget.first);
  late var _index = widget.first;
  var _fingers = 0;
  var _zoomed = false;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _setFingers(int fingers) => setState(() => _fingers = fingers);

  void _show(int index) => setState(() {
    _index = index;
    _zoomed = false;
  });

  String _label(int index) => FileTexts.picture(index + 1, widget.pictures.length);

  @override
  Widget build(BuildContext context) => Theme(
    data: AppTheme.dark(),
    child: Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: CommonTexts.close,
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.close_rounded),
        ),
        title: Text(_label(_index)),
        actions: [SaveFileButton(key: ValueKey(_index), file: widget.pictures[_index], compact: true)],
      ),
      body: Listener(
        onPointerDown: (_) => _setFingers(_fingers + 1),
        onPointerUp: (_) => _setFingers(_fingers - 1),
        onPointerCancel: (_) => _setFingers(_fingers - 1),
        child: PageView.builder(
          controller: _pages,
          // Two fingers zoom, and one moves a zoomed picture; neither may turn the page.
          physics: _zoomed || _fingers > 1 ? const NeverScrollableScrollPhysics() : null,
          onPageChanged: _show,
          itemCount: widget.pictures.length,
          itemBuilder: (_, index) => PicturePage(
            key: ValueKey(widget.pictures[index].path),
            file: widget.pictures[index],
            label: _label(index),
            onZoomed: (zoomed) => setState(() => _zoomed = zoomed),
          ),
        ),
      ),
    ),
  );
}
