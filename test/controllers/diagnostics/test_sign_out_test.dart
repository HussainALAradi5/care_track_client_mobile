import 'package:care_track_client_mobile/controllers/auth/auth_controller.dart';
import 'package:care_track_client_mobile/controllers/core/service_providers.dart';
import 'package:care_track_client_mobile/controllers/diagnostics/my_tests_controller.dart';
import 'package:care_track_client_mobile/controllers/diagnostics/test_order_draft_controller.dart';
import 'package:care_track_client_mobile/controllers/diagnostics/test_review_note_controller.dart';
import 'package:care_track_client_mobile/services/api/api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../support/api_harness.dart';
import '../../support/test_order_json.dart';

void main() {
  test('signing out forgets the tests being ordered, the note and the results', () async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final server = FakeServer((_) => pageOf([myTestJson()]));
    final c = ProviderContainer.test(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(preferences),
        apiClientProvider.overrideWithValue(ApiClient(FakeTokens(), dio: dioFor(server))),
        authControllerProvider.overrideWith(() => FixedAuth(doctor)),
      ],
    );
    await c.read(authControllerProvider.future);
    c.listen(myTestsProvider, (_, _) {});
    await c.read(myTestsProvider.future);
    expect(c.read(myTestsProvider).value?.items, hasLength(1));
    c.read(testOrderDraftProvider('a1').notifier).setQuestion('Diabetes?');
    c.read(testReviewNoteProvider('to1').notifier).write('Eat less sugar', shown: 1);

    await (c.read(authControllerProvider.notifier) as FixedAuth).signOutLocally();
    await c.pump();
    await c.read(myTestsProvider.future);
    expect(c.read(testOrderDraftProvider('a1')).question, isEmpty);
    expect(c.read(testReviewNoteProvider('to1')).text, isEmpty);
    expect(c.read(myTestsProvider).value?.items, isEmpty);
  });
}
