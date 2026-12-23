import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/texts/visit_texts.dart';
import '../../../models/care/session_treatment.dart';
import '../../../models/common/paged_items.dart';
import '../../../utilities/time/dates.dart';
import '../../common/feedback/paged_list.dart';
import 'record_card.dart';

/// The treatments of a visit, as the clinician and the patient both read them.
class TreatmentList extends StatelessWidget {
  const TreatmentList({
    super.key,
    required this.value,
    required this.emptyTitle,
    required this.onRetry,
    required this.onLoadMore,
  });

  final AsyncValue<PagedItems<SessionTreatment>> value;
  final String emptyTitle;
  final VoidCallback onRetry;
  final Future<void> Function() onLoadMore;

  @override
  Widget build(BuildContext context) => PagedList<SessionTreatment>(
    value: value,
    insideCard: true,
    idOf: (t) => t.id,
    emptyIcon: Icons.healing_rounded,
    emptyTitle: emptyTitle,
    onRetry: onRetry,
    onLoadMore: onLoadMore,
    itemBuilder: (t) => RecordCard(
      title: t.treatmentTypeName,
      meta: [if (t.performedByName.isNotEmpty) t.performedByName, shortDateTime(t.performedAt)].join(' · '),
      lines: [t.description, VisitTexts.outcomeLine(t.outcome)],
    ),
  );
}
