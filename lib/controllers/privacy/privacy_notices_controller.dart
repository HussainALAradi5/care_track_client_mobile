import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/privacy/privacy_notice.dart';
import '../auth/auth_controller.dart';
import '../core/service_providers.dart';
import '../ui/language_controller.dart';

/// The notices of the person's Organizations, for My data.
final privacyNoticesProvider = FutureProvider.autoDispose<List<PrivacyNotice>>((ref) async {
  ref.watch(languageProvider);
  if (ref.watch(signedInUserIdProvider) == null) return const [];
  return ref.read(privacyServiceProvider).notices();
});
