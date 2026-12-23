import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_spacing.dart';
import '../../constants/texts/test_texts.dart';
import '../../controllers/diagnostics/my_tests_controller.dart';
import '../../models/diagnostics/test_order.dart';
import '../../widgets/common/feedback/app_snack.dart';
import '../../widgets/common/feedback/async_body.dart';
import '../../widgets/diagnostics/my_test_details.dart';
import '../../widgets/layout/page_heading.dart';

/// One of the patient's own tests.
class ResultScreen extends ConsumerWidget {
  const ResultScreen({super.key, required this.orderId});

  final String orderId;

  /// What is shown stays when loading again fails.
  Future<void> _refresh(BuildContext context, WidgetRef ref) async {
    try {
      ref.invalidate(myTestProvider(orderId));
      await ref.read(myTestProvider(orderId).future);
    } catch (error) {
      if (context.mounted) AppSnack.error(context, error);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final test = ref.watch(myTestProvider(orderId));
    return RefreshIndicator(
      onRefresh: () => _refresh(context, ref),
      child: ListView(
        padding: AppSpacing.page,
        children: [
          PageHeading(title: test.value?.testName ?? TestTexts.myOne),
          const SizedBox(height: AppSpacing.medium),
          AsyncBody<TestOrder?>(
            value: test,
            onRetry: () => ref.invalidate(myTestProvider(orderId)),
            data: (order) => order == null ? const SizedBox.shrink() : MyTestDetails(order: order),
          ),
        ],
      ),
    );
  }
}
