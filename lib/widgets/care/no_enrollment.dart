import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../controllers/guardians/acting_controller.dart';
import '../../constants/texts/family_texts.dart';
import '../../constants/route_paths.dart';
import '../../constants/texts/booking_texts.dart';
import '../../constants/texts/care_mode_texts.dart';
import '../common/feedback/empty_state.dart';

/// Shown on patient screens when the signed-in person is not enrolled at any active Hospital.
class NoEnrollment extends ConsumerWidget {
  const NoEnrollment({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isActing = ref.watch(childInCareProvider) != null;
    return EmptyState(
      icon: Icons.domain_disabled_rounded,
      title: BookingTexts.noHospitals,
      hint: isActing ? FamilyTexts.noHospitalHint : BookingTexts.noHospitalsHint,
      action: TextButton(
        onPressed: () => context.push(isActing ? RoutePaths.family : RoutePaths.hospitals),
        child: Text(isActing ? FamilyTexts.title : CareModeTexts.hospitals),
      ),
    );
  }
}
