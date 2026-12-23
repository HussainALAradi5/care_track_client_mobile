import 'dart:async';
import 'dart:typed_data';

import 'package:care_track_client_mobile/constants/file_styles.dart';
import 'package:care_track_client_mobile/controllers/auth/auth_controller.dart';
import 'package:care_track_client_mobile/controllers/core/service_providers.dart';
import 'package:care_track_client_mobile/controllers/files/picture_controller.dart';
import 'package:care_track_client_mobile/enums/files/media_status.dart';
import 'package:care_track_client_mobile/models/files/stored_file.dart';
import 'package:care_track_client_mobile/services/api/api_client.dart';
import 'package:care_track_client_mobile/widgets/files/picture_thumbnail.dart';
import 'package:care_track_client_mobile/widgets/files/picture_viewer.dart';
import 'package:care_track_client_mobile/widgets/files/stored_files.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../support/api_harness.dart';
import '../../support/pictures.dart';

StoredFile picture(int n) =>
    StoredFile(path: '/p$n', name: 'p$n.png', contentType: 'image/png', status: MediaStatus.available);

const _pdf = StoredFile(path: '/d1', name: 'd1.pdf', contentType: 'application/pdf', status: MediaStatus.available);

Future<FakeServer> pumpFiles(
  WidgetTester tester,
  List<StoredFile> files,
  Object? Function(RequestOptions r) respond,
) async {
  final server = await pumpScreen(
    tester,
    StoredFiles(files: files, pictureSize: FileStyles.resultPicture),
    respond,
    overrides: [authControllerProvider.overrideWith(() => FixedAuth(patient))],
  );
  await drawPictures(tester);
  return server;
}

Future<void> openSecond(WidgetTester tester) async {
  await tester.tap(find.byType(PictureThumbnail).at(1));
  await tester.pumpAndSettle();
  await drawPictures(tester);
}

double scaleOf(WidgetTester tester) => tester
    .widget<InteractiveViewer>(find.byType(InteractiveViewer))
    .transformationController!
    .value
    .getMaxScaleOnAxis();

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  setUpAll(setUpPictures);

  testWidgets('small pictures are named, decoded at their own size, and counted without the PDF', (tester) async {
    final handle = tester.ensureSemantics();
    final server = await pumpFiles(tester, [picture(1), _pdf, picture(2)], (_) => onePixel);
    expect(find.bySemanticsLabel('Picture 1 of 2'), findsOneWidget);
    expect(find.bySemanticsLabel('Picture 2 of 2'), findsOneWidget);
    expect([for (final r in server.requests) r.path], ['/p1', '/p2'], reason: 'the PDF is read only to save it');
    final image = tester.widget<Image>(find.byType(Image).first).image as ResizeImage;
    expect((image.width, image.height, image.policy), (120, 120, ResizeImagePolicy.fit));
    handle.dispose();
  });

  testWidgets('the viewer starts at the tapped picture, and a swipe shows the others', (tester) async {
    final handle = tester.ensureSemantics();
    await pumpFiles(tester, [picture(1), picture(2), picture(3)], (_) => onePixel);
    await openSecond(tester);
    expect(find.text('Picture 2 of 3'), findsOneWidget);
    await tester.fling(find.byType(PageView), const Offset(-600, 0), 2000);
    await tester.pumpAndSettle();
    await drawPictures(tester);
    expect(find.text('Picture 3 of 3'), findsOneWidget);
    expect(find.bySemanticsLabel('Picture 3 of 3'), findsNWidgets(2), reason: 'the title and the picture');
    await tester.fling(find.byType(PageView), const Offset(600, 0), 2000);
    await tester.pumpAndSettle();
    expect(find.text('Picture 2 of 3'), findsOneWidget);
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.byType(PictureViewer), findsNothing);
    handle.dispose();
  });

  testWidgets('a quick swipe, which comes in large steps, turns the page too', (tester) async {
    await pumpFiles(tester, [picture(1), picture(2), picture(3)], (_) => onePixel);
    await openSecond(tester);
    final finger = await tester.startGesture(tester.getCenter(find.byType(PageView)));
    for (var i = 0; i < 3; i++) {
      await finger.moveBy(const Offset(-250, 0));
      await tester.pump();
    }
    await finger.up();
    await tester.pumpAndSettle();
    expect(find.text('Picture 3 of 3'), findsOneWidget);
  });

  testWidgets('two fingers zoom without turning the page, and a zoomed picture moves instead', (tester) async {
    await pumpFiles(tester, [picture(1), picture(2), picture(3)], (_) => onePixel);
    await openSecond(tester);
    final center = tester.getCenter(find.byType(PageView));
    final left = await tester.startGesture(center - const Offset(40, 0), pointer: 7);
    final right = await tester.startGesture(center + const Offset(40, 0), pointer: 8);
    await tester.pump();
    for (var i = 0; i < 8; i++) {
      await left.moveBy(const Offset(-20, 0));
      await right.moveBy(const Offset(20, 0));
      await tester.pump();
    }
    await left.up();
    await right.up();
    await tester.pumpAndSettle();
    expect(scaleOf(tester), greaterThan(1.5));
    expect(find.text('Picture 2 of 3'), findsOneWidget);

    await tester.drag(find.byType(PageView), const Offset(-600, 0));
    await tester.pumpAndSettle();
    expect(find.text('Picture 2 of 3'), findsOneWidget);
  });

  testWidgets('a failed load says why, and Try again shows the picture', (tester) async {
    Object? answer = const Failure(409, 'MEDIA_UNAVAILABLE');
    await pumpFiles(tester, [picture(1)], (_) => answer);
    expect(find.text('This file has not been checked yet.'), findsOneWidget);
    expect(find.byType(Image), findsNothing);
    answer = onePixel;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    await drawPictures(tester);
    expect(find.text('Try again'), findsNothing);
    expect(find.byType(Image), findsOneWidget);
  });

  testWidgets('offline says so', (tester) async {
    await pumpFiles(tester, [
      picture(1),
    ], (r) => throw DioException(requestOptions: r, type: DioExceptionType.connectionError));
    expect(find.textContaining('You are offline'), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('bytes that are no picture show an error, small and large', (tester) async {
    await pumpFiles(tester, [
      picture(1),
      picture(2),
    ], (r) => r.path == '/p1' ? onePixel : Uint8List.fromList([1, 2, 3]));
    expect(find.text('This picture cannot be shown.'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.bySemanticsLabel('Picture 1 of 2'));
    await tester.pumpAndSettle();
    await tester.fling(find.byType(PageView), const Offset(-600, 0), 2000);
    await tester.pumpAndSettle();
    await drawPictures(tester);
    expect(find.text('Picture 2 of 2'), findsOneWidget);
    expect(find.text('This picture cannot be shown.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a picture far down is read only when it comes near, and let go when it is far again', (tester) async {
    const gap = 5000.0;
    final scroll = ScrollController();
    addTearDown(scroll.dispose);
    final server = await pumpScreen(
      tester,
      SingleChildScrollView(
        controller: scroll,
        child: Column(
          children: [
            const SizedBox(height: gap),
            StoredFiles(files: [picture(1)], pictureSize: FileStyles.resultPicture),
            const SizedBox(height: gap),
          ],
        ),
      ),
      (_) => onePixel,
      overrides: [authControllerProvider.overrideWith(() => FixedAuth(patient))],
    );
    await drawPictures(tester);
    expect(server.requests, isEmpty);
    scroll.jumpTo(gap - 1000);
    await tester.pumpAndSettle();
    await drawPictures(tester);
    expect(server.requests, hasLength(1));
    expect(find.byType(Image), findsOneWidget);

    final container = ProviderScope.containerOf(tester.element(find.byType(StoredFiles)));
    final provider = pictureProvider((userId: patient.userId, path: '/p1'));
    expect(container.read(provider.exists), isTrue);
    scroll.jumpTo(0);
    await tester.pumpAndSettle();
    expect(find.byType(Image), findsNothing);
    expect(container.read(provider.exists), isFalse);
    expect(imageCache.currentSize, 0);
  });

  testWidgets('a picture that moves up because something above closed is read without scrolling', (tester) async {
    final gap = ValueNotifier(5000.0);
    addTearDown(gap.dispose);
    final server = await pumpScreen(
      tester,
      ListView(
        children: [
          ValueListenableBuilder(
            valueListenable: gap,
            builder: (_, height, _) => SizedBox(height: height),
          ),
          StoredFiles(files: [picture(1)], pictureSize: FileStyles.resultPicture),
        ],
      ),
      (_) => onePixel,
      overrides: [authControllerProvider.overrideWith(() => FixedAuth(patient))],
    );
    expect(server.requests, isEmpty);
    gap.value = 0;
    await tester.pumpAndSettle();
    expect(server.requests, hasLength(1));
  });

  testWidgets('three pictures load at once, the others wait their turn, also after a failure', (tester) async {
    final answers = <String, Completer<Object?>>{};
    final server = FakeServer((r) => (answers[r.path] = Completer()).future);
    final container = ProviderContainer.test(
      retry: (_, _) => null,
      overrides: [apiClientProvider.overrideWithValue(ApiClient(FakeTokens(), dio: dioFor(server)))],
    );
    for (var n = 1; n <= 5; n++) {
      container.listen(pictureProvider((userId: 'u1', path: '/p$n')), (_, _) {}, onError: (_, _) {});
    }
    await tester.pumpAndSettle();
    expect(answers.keys, ['/p1', '/p2', '/p3']);
    answers['/p2']!.complete(const Failure(500, 'INTERNAL_ERROR'));
    await tester.pumpAndSettle();
    expect(answers.keys, ['/p1', '/p2', '/p3', '/p4']);
    answers['/p1']!.complete(onePixel);
    await tester.pumpAndSettle();
    expect(answers.keys, hasLength(5));
  });

  testWidgets('signed out, the pictures and their bytes are gone', (tester) async {
    final server = await pumpFiles(tester, [picture(1)], (_) => onePixel);
    expect(find.byType(Image), findsOneWidget);
    expect(imageCache.currentSize, 1);
    final container = ProviderScope.containerOf(tester.element(find.byType(StoredFiles)));
    final auth = container.read(authControllerProvider.notifier) as FixedAuth;
    await auth.signOutLocally();
    await tester.pumpAndSettle();
    expect(find.byType(Image), findsNothing);
    expect(imageCache.currentSize, 0);
    expect(imageCache.liveImageCount, 0);
    expect(server.requests, hasLength(1));
    expect(container.read(pictureProvider((userId: patient.userId, path: '/p1')).exists), isFalse);
  });

  testWidgets("another person's pictures are read again as that person, never shown from before", (tester) async {
    var fails = false;
    final server = await pumpFiles(tester, [
      picture(1),
    ], (_) => fails ? const Failure(404, 'MEDIA_NOT_FOUND') : onePixel);
    fails = true;
    final container = ProviderScope.containerOf(tester.element(find.byType(StoredFiles)));
    (container.read(authControllerProvider.notifier) as FixedAuth).become(doctor);
    await tester.pumpAndSettle();
    expect(find.byType(Image), findsNothing);
    expect(find.text('This file is not available.'), findsOneWidget);
    expect(server.requests, hasLength(2));
  });
}
