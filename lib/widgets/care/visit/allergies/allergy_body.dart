import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../constants/allergy_styles.dart';
import '../../../../constants/texts/common_texts.dart';
import '../../../../models/care/allergy_overview.dart';
import '../../../../utilities/http/settled_value.dart';
import 'allergy_notice.dart';
import 'allergy_skeleton.dart';

/// Loading, failed or [data]. Unlike other lists a failed refresh hides what was loaded before: allergies that may
/// have changed meanwhile must not read as the latest.
class AllergyBody extends StatelessWidget {
  const AllergyBody({super.key, required this.value, required this.onRetry, required this.data});

  final AsyncValue<AllergyOverview?> value;
  final VoidCallback onRetry;
  final Widget Function(AllergyOverview overview) data;

  @override
  Widget build(BuildContext context) {
    if (hasFailed(value)) {
      return AllergyNotice(status: AllergyStyles.loadFailed, actionLabel: CommonTexts.retry, onAction: onRetry);
    }
    // While another hospital's list loads, the last one's must not show.
    final overview = value.hasError || value.isReloading ? null : value.value;
    if (overview != null) return data(overview);
    return value.isLoading ? const AllergySkeleton() : const SizedBox.shrink();
  }
}
