import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/privacy/privacy_notice.dart';
import '../auth/auth_controller.dart';
import '../core/service_providers.dart';
import '../ui/language_controller.dart';

/// The notices the signed-in person has not read; the app opens on them while there are any. A failed call counts as
/// none, so it never keeps anybody from their screens: the notice comes back at the next start.
class DueNoticesController extends AsyncNotifier<List<PrivacyNotice>> {
  @override
  Future<List<PrivacyNotice>> build() async {
    // Names come in the language of the app.
    ref.watch(languageProvider);
    if (ref.watch(signedInUserIdProvider) == null) return const [];
    try {
      return await ref.read(privacyServiceProvider).dueNotices();
    } catch (_) {
      return const [];
    }
  }

  Future<void> markRead() async {
    final service = ref.read(privacyServiceProvider);
    try {
      await Future.wait([for (final notice in state.value ?? const <PrivacyNotice>[]) service.markRead(notice)]);
    } catch (_) {
      // The text may have changed meanwhile: show the latest, and say what went wrong.
      ref.invalidateSelf();
      rethrow;
    }
    state = const AsyncData([]);
  }
}

final dueNoticesProvider = AsyncNotifierProvider<DueNoticesController, List<PrivacyNotice>>(DueNoticesController.new);
