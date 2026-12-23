import 'package:flutter/material.dart';

import '../../../../constants/app_spacing.dart';
import '../../../../constants/texts/common_texts.dart';
import '../../../common/feedback/shimmer_box.dart';

/// Holds the place of one allergy line while it loads.
class AllergySkeleton extends StatelessWidget {
  const AllergySkeleton({super.key});

  @override
  Widget build(BuildContext context) => Semantics(
    label: CommonTexts.loading,
    child: const ShimmerBox(height: AppSpacing.xLarge * 2, radius: AppSpacing.medium),
  );
}
