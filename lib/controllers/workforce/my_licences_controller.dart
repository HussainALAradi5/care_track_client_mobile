import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../utilities/text/isolate.dart';
import '../../enums/identity/user_type.dart';
import '../../models/workforce/licence.dart';
import '../auth/auth_controller.dart';
import '../core/service_providers.dart';
import '../identity/staff_context_controller.dart';

/// The jobs that need a licence.
const _licensed = {UserType.doctor, UserType.nurse, UserType.pharmacist};

/// True for somebody whose job needs a licence.
final needsLicenceProvider = Provider<bool>(
  (ref) => _licensed.contains(ref.watch(authControllerProvider).value?.userType),
);

/// The person's own licence in each Organization they work for, with the names of its Hospitals.
final myLicencesProvider = FutureProvider.autoDispose<List<({String place, Licence licence})>>((ref) async {
  final userId = ref.watch(signedInUserIdProvider);
  if (userId == null || !ref.watch(needsLicenceProvider)) return const [];
  final hospitals = (await ref.watch(staffContextProvider.future)).hospitals;
  final names = <String, List<String>>{};
  for (final hospital in hospitals) {
    (names[hospital.organizationId] ??= []).add(hospital.name);
  }
  final service = ref.read(licenceServiceProvider);
  return Future.wait([
    for (final MapEntry(key: id, value: places) in names.entries)
      service.of(id, userId).then((licence) => (place: places.join(listSeparator), licence: licence)),
  ]);
});
