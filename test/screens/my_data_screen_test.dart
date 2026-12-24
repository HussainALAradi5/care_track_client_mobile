import 'dart:typed_data';

import 'package:care_track_client_mobile/controllers/auth/auth_controller.dart';
import 'package:care_track_client_mobile/controllers/core/service_providers.dart';
import 'package:care_track_client_mobile/interfaces/files/file_access.dart';
import 'package:care_track_client_mobile/models/files/picked_attachment.dart';
import 'package:care_track_client_mobile/screens/privacy/my_data_screen.dart';
import 'package:care_track_client_mobile/services/auth/auth_service.dart';
import 'package:care_track_client_mobile/services/auth/token_storage.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import '../support/api_harness.dart';
import '../support/privacy_json.dart';

class FakeSignIn extends AuthService {
  FakeSignIn({required this.isCompleted}) : super(const FlutterAppAuth(), TokenStorage(const FlutterSecureStorage()));

  final bool isCompleted;
  int asked = 0;

  @override
  Future<bool> signInAgain() async {
    asked++;
    return isCompleted;
  }
}

class SavedFiles implements FileAccess {
  final saved = <String, Uint8List>{};

  @override
  Future<bool> save(String fileName, Uint8List bytes) async {
    saved[fileName] = bytes;
    return true;
  }

  @override
  Future<List<PickedAttachment>> pickAttachments(List<String> extensions) async => const [];
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  final zip = Uint8List.fromList([80, 75, 3, 4]);

  Object? answers(RequestOptions r) => switch (r.path) {
    '/privacy/notices' => [privacyNoticeJson()],
    '/privacy/requests/mine' => pageOf([privacyRequestJson()]),
    _ => privacyRequestJson(status: 'WITHDRAWN'),
  };

  Future<(FakeServer, SavedFiles)> open(
    WidgetTester tester,
    Object? Function(RequestOptions) respond, {
    FakeSignIn? signIn,
  }) async {
    final files = SavedFiles();
    final server = await pumpScreen(
      tester,
      const MyDataScreen(),
      respond,
      overrides: [
        authControllerProvider.overrideWith(() => FixedAuth(patient)),
        authServiceProvider.overrideWithValue(signIn ?? FakeSignIn(isCompleted: true)),
        fileAccessProvider.overrideWithValue(files),
      ],
    );
    return (server, files);
  }

  testWidgets('an old sign-in is renewed once, then the copy is saved', (tester) async {
    final signIn = FakeSignIn(isCompleted: true);
    final (_, files) = await open(
      tester,
      (r) => r.path != '/privacy/hospitals/h1/copy'
          ? answers(r)
          : signIn.asked == 0
          ? const Failure(403, 'SIGN_IN_AGAIN')
          : zip,
      signIn: signIn,
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pumpAndSettle();
    expect(signIn.asked, 1);
    expect(files.saved, {'my-data.zip': zip});
    expect(find.text('Your copy is saved.'), findsOneWidget);
  });

  testWidgets('closing the sign-in saves nothing', (tester) async {
    final (_, files) = await open(
      tester,
      (r) => r.path.endsWith('/copy') ? const Failure(403, 'SIGN_IN_AGAIN') : answers(r),
      signIn: FakeSignIn(isCompleted: false),
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pumpAndSettle();
    expect(files.saved, isEmpty);
    expect(find.text('Your copy is saved.'), findsNothing);
  });

  testWidgets('sends a request to the only organization and withdraws one', (tester) async {
    final (server, _) = await open(tester, answers);
    expect(find.text('My birth date is wrong'), findsOneWidget);
    expect(find.text('Who to ask'), findsNothing);

    await tester.tap(find.text('What do you need?'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Stop a use of my data').last);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), ' No reminders ');
    await tester.pump();
    await tester.tap(find.text('Send request'));
    await tester.pumpAndSettle();
    expect(server.lastTo('/privacy/requests').data, {
      'organizationId': 'o1',
      'kind': 'STOP_USE',
      'details': 'No reminders',
    });

    await tester.tap(find.text('Withdraw'));
    // The button spins while the sheet is open, so nothing settles.
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.widgetWithText(FilledButton, 'Withdraw'));
    await tester.pumpAndSettle();
    expect(server.lastTo('/privacy/requests/r1/withdraw').data, {'expectedVersion': 4});
  });

  testWidgets('the notice reads from the right in Arabic', (tester) async {
    await open(tester, answers);
    expect(find.text('We treat you'), findsOneWidget);
    await tester.tap(find.text('العربية'));
    await tester.pumpAndSettle();
    final text = find.text('نعالجك');
    expect(Directionality.of(tester.element(text)), TextDirection.rtl);
  });
}
