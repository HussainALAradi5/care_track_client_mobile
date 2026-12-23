import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../constants/allergy_styles.dart';
import '../../../../constants/texts/history_texts.dart';
import '../../../../controllers/care/patient_allergies_controller.dart';
import '../../../../enums/care/allergy_state.dart';
import '../patient_history_page.dart';
import 'allergy_body.dart';
import 'allergy_notice.dart';

/// The patient's allergies in one line. When nobody has asked, it leads to the history, where they are recorded.
class AllergyLine extends ConsumerWidget {
  const AllergyLine({super.key, required this.patientId, this.alwaysLinked = false});

  final String patientId;

  /// Leads to the history whatever the state, for a form that covers the visit.
  final bool alwaysLinked;

  void _openHistory(BuildContext context) =>
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => PatientHistoryPage(patientId: patientId)));

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allergies = patientAllergiesProvider(patientId);
    return AllergyBody(
      value: ref.watch(allergies),
      onRetry: ref.read(allergies.notifier).reload,
      data: (overview) => AllergyNotice(
        status: AllergyStyles.overview(overview),
        actionLabel: alwaysLinked || overview.state == AllergyState.notAsked ? HistoryTexts.open : null,
        onAction: () => _openHistory(context),
      ),
    );
  }
}
