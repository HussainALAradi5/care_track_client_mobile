import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// A PNG of one pixel.
final onePixel = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==',
);

/// In real time, which [drawPictures] needs, google_fonts would find that its fonts are missing and fail the test.
/// With no answer about the assets it waits, as it does in the test's own clock.
void setUpPictures() => TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger.setMockMessageHandler(
  'flutter/assets',
  (_) => Completer<ByteData?>().future,
);

/// Pictures are decoded outside the test's own clock, so they need real time before they show or fail.
Future<void> drawPictures(WidgetTester tester) async {
  await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
  await tester.pumpAndSettle();
}

/// TestFileDto as the server sends it.
Map<String, dynamic> testFileJson(String id, {String contentType = 'image/png', String status = 'AVAILABLE'}) => {
  'id': id,
  'contentType': contentType,
  'sizeBytes': 100,
  'status': status,
};
