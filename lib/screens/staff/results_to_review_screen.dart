import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../constants/permission_codes.dart';
import '../../constants/route_paths.dart';
import '../../constants/texts/test_texts.dart';
import '../../controllers/diagnostics/tests_to_review_controller.dart';
import '../../models/diagnostics/test_order.dart';
import '../../utilities/http/settled_value.dart';
import '../../widgets/common/feedback/app_snack.dart';
import '../../widgets/common/feedback/paged_list.dart';
import '../../widgets/diagnostics/test_to_review_tile.dart';
import '../../widgets/layout/staff_page.dart';

/// Results of the doctor's patients that nobody has reviewed, urgent first; tap one to read and review it.
class ResultsToReviewScreen extends ConsumerWidget {
  const ResultsToReviewScreen({super.key});

  /// What is shown stays when loading again fails.
  Future<void> _refresh(BuildContext context, WidgetRef ref) async {
    try {
      await ref.read(testsToReviewProvider.notifier).refresh();
    } catch (error) {
      if (context.mounted) AppSnack.error(context, error);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => StaffPage(
    title: TestTexts.toReviewTitle,
    subtitle: TestTexts.toReviewSubtitle,
    permission: PermissionCodes.testOrder,
    onRefresh: () => _refresh(context, ref),
    children: [
      PagedList<TestOrder>(
        value: failureOverEmpty(ref.watch(testsToReviewProvider)),
        idOf: (o) => o.id,
        emptyIcon: Icons.task_alt_rounded,
        emptyTitle: TestTexts.noResultsWaiting,
        emptyHint: TestTexts.noResultsWaitingHint,
        onRetry: () => ref.invalidate(testsToReviewProvider),
        onLoadMore: () => ref.read(testsToReviewProvider.notifier).loadMore(),
        itemBuilder: (o) => TestToReviewTile(order: o, onTap: () => context.push(RoutePaths.staffResult(o.id))),
      ),
    ],
  );
}
