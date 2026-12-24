import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../dtos/guardians/ask_guardianship_request.dart';
import '../../models/guardians/child_in_care.dart';
import '../../models/guardians/my_child.dart';
import '../auth/auth_controller.dart';
import '../core/service_providers.dart';
import '../ui/language_controller.dart';

/// The children the signed-in person looks after or asked for.
class FamilyController extends AsyncNotifier<List<MyChild>> {
  @override
  Future<List<MyChild>> build() async {
    // Names come in the language of the app.
    ref.watch(languageProvider);
    return ref.watch(signedInUserIdProvider) == null ? const [] : await ref.read(familyServiceProvider).children();
  }

  Future<List<MyChild>> refresh() {
    ref.invalidateSelf();
    return future;
  }

  Future<MyChild> ask(AskGuardianshipRequest request) async {
    final child = await ref.read(familyServiceProvider).ask(request);
    ref.invalidateSelf();
    return child;
  }

  /// The list is read again also after a refusal: the hospital may have decided meanwhile.
  Future<void> stop(MyChild child) async {
    try {
      await ref.read(familyServiceProvider).stop(child.id);
    } finally {
      ref.invalidateSelf();
    }
  }
}

final familyProvider = AsyncNotifierProvider<FamilyController, List<MyChild>>(FamilyController.new);

/// Whom the person may act for now.
final peopleInCareProvider = Provider<List<ChildInCare>>(
  (ref) => ChildInCare.of(ref.watch(familyProvider).value ?? const []),
);
