import 'dart:async';

import 'package:care_track_client_mobile/controllers/auth/auth_controller.dart';
import 'package:care_track_client_mobile/controllers/core/service_providers.dart';
import 'package:care_track_client_mobile/controllers/files/file_saver.dart';
import 'package:care_track_client_mobile/controllers/files/picture_controller.dart';
import 'package:care_track_client_mobile/enums/files/media_status.dart';
import 'package:care_track_client_mobile/models/files/stored_file.dart';
import 'package:care_track_client_mobile/services/api/api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/api_harness.dart';
import '../../support/chat_widgets.dart' show FakeFiles;
import '../../support/pictures.dart';

const _file = StoredFile(path: '/d1', name: 'd1.pdf', contentType: 'application/pdf', status: MediaStatus.available);

Future<ProviderContainer> containerOf(FakeServer server, FakeFiles files) async {
  final c = ProviderContainer.test(
    retry: (_, _) => null,
    overrides: [
      apiClientProvider.overrideWithValue(ApiClient(FakeTokens(), dio: dioFor(server))),
      authControllerProvider.overrideWith(() => FixedAuth(patient)),
      fileAccessProvider.overrideWithValue(files),
    ],
  );
  await c.read(authControllerProvider.future);
  return c;
}

void main() {
  test('a file that arrives after signing out is not saved', () async {
    final arrives = Completer<Object?>();
    final files = FakeFiles();
    final c = await containerOf(FakeServer((_) => arrives.future), files);
    final saving = c.read(fileSaverProvider).save(_file);
    await (c.read(authControllerProvider.notifier) as FixedAuth).signOutLocally();
    arrives.complete(onePixel);
    expect(await saving, isFalse);
    expect(files.saved, isEmpty);
  });

  test('the bytes go as soon as nothing shows the picture', () async {
    final server = FakeServer((_) => onePixel);
    final c = await containerOf(server, FakeFiles());
    final provider = pictureProvider((userId: 'u1', path: '/p1'));
    final shown = c.listen(provider, (_, _) {});
    expect(await c.read(provider.future), onePixel);
    expect(c.read(provider.exists), isTrue);
    shown.close();
    await c.pump();
    expect(c.read(provider.exists), isFalse);
  });
}
