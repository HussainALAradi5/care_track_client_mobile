import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../dtos/common/page_request.dart';
import '../../dtos/privacy/create_privacy_request.dart';
import '../../models/common/page_result.dart';
import '../../models/common/paged_items.dart';
import '../../models/privacy/privacy_request.dart';
import '../guardians/acting_controller.dart';
import '../care/hospital_paged_controller.dart';
import '../core/service_providers.dart';

/// What the person asked about their data, newest first, keyed on who is signed in so sign-out empties it.
class MyPrivacyRequestsController extends HospitalPagedController<PrivacyRequest> {
  @override
  String? watchHospitalId() => ref.watch(carePatientIdProvider);

  @override
  String? readHospitalId() => ref.read(carePatientIdProvider);

  @override
  Future<PageResult<PrivacyRequest>> fetch(String hospitalId, PageRequest request) =>
      ref.read(privacyServiceProvider).mine(request);

  Future<void> ask(CreatePrivacyRequest request) async {
    await ref.read(privacyServiceProvider).ask(request);
    await refresh();
  }

  Future<void> withdraw(PrivacyRequest request) =>
      changeThenRefresh(() => ref.read(privacyServiceProvider).withdraw(request));
}

final myPrivacyRequestsProvider =
    AsyncNotifierProvider.autoDispose<MyPrivacyRequestsController, PagedItems<PrivacyRequest>>(
      MyPrivacyRequestsController.new,
    );
