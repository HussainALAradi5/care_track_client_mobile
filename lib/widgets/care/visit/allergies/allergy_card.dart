import 'package:flutter/material.dart';

import '../../../../constants/allergy_styles.dart';
import '../../../../constants/texts/allergy_texts.dart';
import '../../../../models/care/allergy.dart';
import '../../../../utilities/time/dates.dart';
import '../record_card.dart';

/// One allergy with its reaction and severity; a closed one says who closed it and why.
class AllergyCard extends StatelessWidget {
  const AllergyCard({super.key, required this.allergy, this.onClose});

  final Allergy allergy;

  /// Null where it can only be read.
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final closedAt = allergy.closedAt;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        RecordCard(
          title: allergy.name,
          status: allergy.isActive ? null : AllergyStyles.closed,
          meta: AllergyTexts.recordedBy(allergy.recordedByName, longDate(allergy.recordedAt)),
          lines: [
            AllergyTexts.effect(allergy),
            if (closedAt != null) AllergyTexts.closedBy(allergy.closedByName ?? '', longDate(closedAt)),
            if (allergy.closeReason case final reason?) AllergyTexts.closeReason(reason),
          ],
        ),
        if (allergy.isActive && onClose != null)
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(onPressed: onClose, child: const Text(AllergyTexts.close)),
          ),
      ],
    );
  }
}
