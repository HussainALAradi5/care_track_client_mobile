import 'package:care_track_client_mobile/app.dart';
import 'package:care_track_client_mobile/controllers/auth/auth_controller.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import '../support/api_harness.dart';
import '../support/privacy_json.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<FakeServer> start(WidgetTester tester, Object? Function(RequestOptions) due) => pumpScreen(
    tester,
    const CareTrackApp(),
    (r) => r.path == '/privacy/notices/due' ? due(r) : pageOf([]),
    isApp: true,
    overrides: [authControllerProvider.overrideWith(() => FixedAuth(patient))],
  );

  testWidgets('an unread notice comes first, and reading it opens the app', (tester) async {
    final server = await start(tester, (_) => [privacyNoticeJson()]);
    expect(find.text('Privacy notice'), findsOneWidget);
    await tester.tap(find.text('I have read this'));
    await tester.pumpAndSettle();
    expect(server.lastTo('/privacy/notices/o1/read').data, {'version': 1});
    expect(find.text('Privacy notice'), findsNothing);
    expect(find.text('Overview'), findsWidgets);
  });

  testWidgets('a failed call keeps nobody out', (tester) async {
    await start(tester, (_) => const Failure(500, 'INTERNAL'));
    expect(find.text('Privacy notice'), findsNothing);
    expect(find.text('Overview'), findsWidgets);
  });
}
