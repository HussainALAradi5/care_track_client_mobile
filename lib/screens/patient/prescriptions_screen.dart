import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../constants/app_spacing.dart';
import '../../constants/route_paths.dart';
import '../../constants/texts/prescription_texts.dart';
import '../../controllers/pharmacy/my_prescriptions_controller.dart';
import '../../models/pharmacy/prescription.dart';
import '../../widgets/common/feedback/app_snack.dart';
import '../../widgets/common/feedback/paged_list.dart';
import '../../widgets/layout/page_heading.dart';
import '../../widgets/pharmacy/prescription_tile.dart';

/// The patient's prescriptions from every hospital, newest first; tap one to read how to take it.
class PrescriptionsScreen extends ConsumerWidget {
  const PrescriptionsScreen({super.key});

  /// What is shown stays when loading again fails.
  Future<void> _refresh(BuildContext context, WidgetRef ref) async {
    try {
      await ref.read(myPrescriptionsProvider.notifier).refresh();
    } catch (error) {
      if (context.mounted) AppSnack.error(context, error);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => RefreshIndicator(
    onRefresh: () => _refresh(context, ref),
    child: ListView(
      padding: AppSpacing.page,
      children: [
        const PageHeading(title: PrescriptionTexts.title, subtitle: PrescriptionTexts.mySubtitle),
        const SizedBox(height: AppSpacing.large),
        PagedList<Prescription>(
          value: ref.watch(myPrescriptionsProvider),
          idOf: (p) => p.id,
          emptyIcon: Icons.medication_outlined,
          emptyTitle: PrescriptionTexts.noPrescriptions,
          onRetry: () => ref.invalidate(myPrescriptionsProvider),
          onLoadMore: () => ref.read(myPrescriptionsProvider.notifier).loadMore(),
          itemBuilder: (p) =>
              PrescriptionTile(prescription: p, onTap: () => context.push(RoutePaths.prescription(p.id))),
        ),
      ],
    ),
  );
}
