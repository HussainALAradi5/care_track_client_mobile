import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../constants/app_spacing.dart';
import '../../constants/route_paths.dart';
import '../../constants/texts/test_texts.dart';
import '../../controllers/diagnostics/my_tests_controller.dart';
import '../../models/diagnostics/test_order.dart';
import '../../utilities/http/settled_value.dart';
import '../../widgets/common/feedback/app_snack.dart';
import '../../widgets/common/feedback/paged_list.dart';
import '../../widgets/diagnostics/my_test_tile.dart';
import '../../widgets/layout/page_heading.dart';

/// The patient's tests from every hospital, newest first; tap one to prepare for it or read its result.
class ResultsScreen extends ConsumerWidget {
  const ResultsScreen({super.key});

  /// What is shown stays when loading again fails.
  Future<void> _refresh(BuildContext context, WidgetRef ref) async {
    try {
      await ref.read(myTestsProvider.notifier).refresh();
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
        const PageHeading(title: TestTexts.myTitle, subtitle: TestTexts.mySubtitle),
        const SizedBox(height: AppSpacing.large),
        PagedList<TestOrder>(
          value: failureOverEmpty(ref.watch(myTestsProvider)),
          idOf: (o) => o.id,
          emptyIcon: Icons.science_outlined,
          emptyTitle: TestTexts.noTests,
          emptyHint: TestTexts.noTestsHint,
          onRetry: () => ref.invalidate(myTestsProvider),
          onLoadMore: () => ref.read(myTestsProvider.notifier).loadMore(),
          itemBuilder: (o) => MyTestTile(order: o, onTap: () => context.push(RoutePaths.result(o.id))),
        ),
      ],
    ),
  );
}
